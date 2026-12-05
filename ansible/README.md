# Cluster management with Ansible

This machine (172.21.0.4) is the control node. It runs Ansible and reaches the
other nodes over SSH with the key `~/.ssh/id_ed25519`.

| File | Purpose |
|---|---|
| `ansible.cfg` | Defaults: inventory path, remote user `milkyway`, 20 hosts in parallel |
| `inventory/hosts.yml` | The list of nodes, in groups `control` and `storage` |
| `inventory/azure_rm.yml.example` | Optional: let Azure supply the node list automatically |
| `playbooks/base.yml` | Base setup: RDMA tools, Soft-RoCE at boot, metrics exporter on port 9100 |
| `playbooks/monitoring.yml` | Prometheus + Grafana on the control node, scraping every node in the inventory |
| `cloud-init/node.yaml` | First-boot setup for new VMs and scale-set instances |

Run every command from this directory so `ansible.cfg` is picked up.

## Add a new node

1. **Create the VM with the cloud-init file as "custom data"** (see below), so it
   sets up Soft-RoCE by itself. SSH access comes from the scale set's SSH key
   setting, which already holds this machine's public key (`~/.ssh/id_ed25519.pub`).
2. **Add it to `inventory/hosts.yml`** under `storage`:
   ```yaml
   storage:
     hosts:
       storage-1: { ansible_host: 172.21.0.5 }
   ```
3. **Check and configure it:**
   ```bash
   ansible all -m ping
   ansible-playbook playbooks/base.yml
   ```

The remote user must be `milkyway` with passwordless sudo (the Azure default for
the admin user). Change `remote_user` in `ansible.cfg` if the new VMs use another name.

## Everyday commands

```bash
ansible all -m ping                                  # who is reachable
ansible storage -a "rdma link"                       # run one command on a group
ansible all -b -a "systemctl is-active softroce"     # -b = with sudo
ansible-playbook playbooks/base.yml --limit storage  # one group only
ansible-playbook playbooks/base.yml --check --diff   # dry run
```

Playbooks are safe to re-run: steps that are already done report `ok`.

## First-boot setup with cloud-init

`cloud-init/node.yaml` runs once when an instance is created. It installs the
RDMA tools and node exporter, and installs a `softroce.service` that creates
`rxe0` on `eth0` at every boot. It does not touch SSH keys.

- **Portal:** when creating the VM or scale set, paste the file into
  *Advanced → Custom data*.
- **CLI:** add `--custom-data cloud-init/node.yaml` to `az vm create` or `az vmss create`.
- **Existing scale set:** `az vmss update --custom-data ...` changes the model;
  only instances created or reimaged afterwards get it.

To check on a new instance: `cloud-init status --long` and `rdma link`.

Keep cloud-init small. Use it for what a node needs before Ansible can reach it,
and put everything else in playbooks, where it can be changed and re-run.

## Monitoring

```bash
ansible-playbook playbooks/monitoring.yml
```

Installs Prometheus (port 9090) and Grafana (port 3000) on the control node. Prometheus
scrapes the node exporter (port 9100) on every node in the inventory every 15 s. Re-run
the playbook after adding nodes to the inventory so they are scraped too.

Both listen on localhost only. To view Grafana from your own computer:

```bash
ssh -L 3000:localhost:3000 milkyway@<control-node>
```

Then open http://localhost:3000 (first login `admin` / `admin`, it asks for a new
password) and go to Dashboards -> Node Exporter Full. Pick a node with the "Nodename"
selector at the top. Add `-L 9090:localhost:9090` to the ssh command to reach the
Prometheus UI as well.

Not covered: Soft-RoCE counters (`rdma stat show link rxe0/1`) and 3FS's own metrics.

## File system comparison

Each file system under test is deployed, benchmarked and removed by playbooks, so every
run can be repeated. Shared settings are in `inventory/group_vars/all.yml`.

| Playbook | Purpose |
|---|---|
| `playbooks/fs-common.yml` | fio, Podman, LVM tools, host names on all nodes. Touches no data disks |
| `playbooks/disk-baseline.yml -e allow_write=true` | Raw speed of the data disks (writes to them; only runs if they are empty) |
| `playbooks/ceph-deploy.yml` | Ceph 20.2.0 via cephadm: 24 OSDs, 3 copies, CephFS mounted at `/fsbench/cephfs`. Add `-e @playbooks/vars/ceph-tuned.yml` on a fresh deploy for the tuned profile |
| `playbooks/ceph-teardown.yml -e confirm=yes` | Remove Ceph and wipe its disks |
| `playbooks/beegfs-deploy.yml` | BeeGFS 8.4 over TCP: 24 storage targets, no mirroring, mounted at `/fsbench/beegfs`. Needs Secure Boot off on the client. Add `-e @playbooks/vars/beegfs-tuned.yml` for the tuned profile |
| `playbooks/beegfs-teardown.yml -e confirm=yes` | Remove BeeGFS and wipe its disks |
| `playbooks/3fs-build.yml` | Build 3FS in an Ubuntu 22.04 container and package the runtime image |
| `playbooks/3fs-deploy.yml -e @playbooks/vars/3fs-tuned.yml` | 3FS over Soft-RoCE: FoundationDB, mgmtd, meta, 3 storage services, FUSE mount at `/fsbench/3fs` |
| `playbooks/3fs-build.yml -e threefs_ref=dev/tcp-inline` | Build another 3FS branch. `--tags compile` compiles without replacing the image |
| `playbooks/3fs-deploy.yml -e @playbooks/vars/3fs-tcp-inline-wide.yml` | 3FS over TCP. Profiles `3fs-tcp`, `3fs-tcp-inline`, `3fs-tcp-inline-wide`, `3fs-tcp-rma`; see `../docs/3fs-tcp.md` |
| `playbooks/3fs-stages.yml -e bench_label=<name>` | Break down storage-service latency per fio test of a finished 3FS run |
| `playbooks/3fs-teardown.yml -e confirm=yes` | Remove 3FS and FoundationDB and wipe their disks (images are kept) |
| `playbooks/bench-fio.yml -e bench_label=<name> -e bench_dir=<dir>` | The 9-test fio suite, for any mount point |

Full CephFS run:

```bash
ansible-playbook playbooks/fs-common.yml
ansible-playbook playbooks/ceph-deploy.yml
ansible-playbook playbooks/bench-fio.yml -e bench_label=cephfs -e bench_dir=/fsbench/cephfs/bench
ansible-playbook playbooks/ceph-teardown.yml -e confirm=yes
```

Results land in `../bench/results/<label>/`: `summary.md` (table), `fio/*.json` (raw),
`params.txt` (exact fio arguments) and, for Ceph, `cluster-info.txt`.

Data disks are selected by size (850-950 GB) and must be empty; they are never chosen by
name, because names differ between nodes. The control node's own disks hold `/data` and
are never used.

Two things learned the hard way, both encoded in the playbooks:

- The Ceph container image is pinned to the version of Ubuntu's `ceph-common` package.
  The default image was newer and wrote keys the installed `ceph` command could not read.
- Ubuntu's `cephadm` package needs `python3-ceph-common` but does not pull it in.

## Dynamic inventory (optional)

With a scale set that grows and shrinks, editing `hosts.yml` by hand gets tedious.
`inventory/azure_rm.yml.example` asks Azure for the node list and groups nodes by
their `role` tag. It needs read access to Azure (a managed identity on this VM
with the Reader role, or `az login`). It has not been tested here.

## Status

- Tested: `base.yml`, `fs-common.yml`, `disk-baseline.yml`, `ceph-deploy.yml` and `bench-fio.yml` on all four nodes; cloud-init on three new instances.
- Tested: both teardown playbooks against full deployments, and the BeeGFS deploy in default and tuned profiles.
- Not tested: dynamic inventory.
