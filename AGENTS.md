# limen

An MCP server that lets an agent into Linux machines, through the files each allows and the scripts
each offers, where every limit is enforced on the machine itself.

**In testing**: its releases are public, but only its author runs it. Until 1.0 a release may break
the request schemas, the hub's tools, `limen.toml`, script headers or the packs' scripts: a breaking
change is a `!` commit, it raises the minor version, and its release notes say what to do.

[`docs/development.md`](docs/development.md) is how limen is built and changed: read it before
touching code. Its rules, its pitfalls ("What has already failed") and its prohibitions hold for
every change. [`docs/spec.md`](docs/spec.md) is the source of truth for the product.

## Checks

`make check`, with `XDG_RUNTIME_DIR` set to a directory of yours that nobody else writes to, up to
`/` (`check.yml` says how): `HOME` is in `/tmp`, and the tests refuse to run scripts there. A change
to the gate, `install`, `join`, SSH or sudo also needs `make e2e`, which needs Docker: the agent's
runner has none, so `e2e.yml` runs it on the pull request.
