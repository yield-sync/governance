# CLAUDE.md

## Versioning

This repo is published to npm as `@yield-sync/governance`. Every PR must bump `version` in `package.json`:

- Patch (`0.0.43` → `0.0.44`) for fixes, config changes and anything that doesn't change the contract's interface
- Minor (`0.0.x` → `0.1.0`) for new features or interface changes
- Major only when asked

Bump it once per PR, in the PR branch, not on `master`. Mention the new version in the PR description.
