# testing-sandbox

A throw-away repository for the live sheets of [testing.nvim](https://github.com/WKDSteve/testing.nvim): a sheet
pushes a commit to a branch `sheet-*`, waits for the run of the workflow `verdict` and checks its conclusion, then
deletes the branch. `main` stays as it is; a sheet removes every `sheet-*` branch before it starts.

The workflow reads the file `verdict` of the commit: `green` passes, anything else fails. Nothing here is code.

The land sheet (`testing.ci-land-also-live`) lands a commit through `testing ci land` with `ci.workflow.land.also`:
the workflows `CI` and `native` run on `main` and on `ci/**` and read the files `ci-verdict` and `native-verdict`.
A green land moves `main` by one commit; that is what it is for.
