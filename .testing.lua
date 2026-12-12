-- testing ci land waits for the run of the workflow native too (the land sheet of testing.nvim)
return { ci = { workflow = { land = { also = { "native" } } } } }
