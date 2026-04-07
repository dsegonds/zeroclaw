# Cherry-Picks Log

Tracks all commits cherry-picked onto the `prod` branch from `origin/master`
that are not part of `upstream/master`. Updated manually after each cherry-pick.

**Protocol:** Cherry-picks are reactive only -- triggered when David hits a bug
and an upstream fix exists. No proactive scanning of upstream commits.

| Date | Commit (origin/master) | Rationale |
|------|------------------------|-----------|
| 2026-04-07 | 89ff2946 | Add .gitignore rule for scripts/local/ (Phase 1 cross-compilation tooling) |
| 2026-04-07 | (new on prod) | Deploy script for Linux x86_64 cross-compilation (tracked on prod, gitignored on master) |
