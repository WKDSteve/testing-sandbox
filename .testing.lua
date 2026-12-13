-- testing ci land waits for the run of the workflow native too (the land sheets of testing.nvim); the profile
-- fast is what the pre-push hook of the worktree land sheet installs with and runs (one git --version)
return {
  ci = {
    default = "fast",
    profiles = { fast = { "ok" } },
    steps = { ok = { run = { "git", "--version" } } },
    workflow = { name = "testing-sandbox", land = { also = { "native" } } },
  },
}
