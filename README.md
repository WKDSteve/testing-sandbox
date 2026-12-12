# testing-sandbox

A throw-away repository for the live sheets of [testing.nvim](https://github.com/WKDSteve/testing.nvim): a sheet
pushes a commit to a branch `sheet-*`, waits for the run of the workflow `verdict` and checks its conclusion, then
deletes the branch. `main` stays as it is; a sheet removes every `sheet-*` branch before it starts.

The workflow reads the file `verdict` of the commit: `green` passes, anything else fails. Nothing here is code.
