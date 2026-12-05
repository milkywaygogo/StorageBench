# Not a valid benchmark result

3FS with its default settings on Soft-RoCE. Writes failed under load: replication forwards
between storage nodes timed out (thousands of "forward failed" / "forward timeout" errors in
the storage logs), fio hit I/O errors, and the 64-job run hung and was stopped by hand.
The files here are kept as a record of that failure. Use the `3fs-tuned` results instead.
