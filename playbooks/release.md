# Playbook: release

1. Confirm main is green (lint, test, build).
2. Decide version bump (semver): breaking = major, feature = minor, fix = patch.
3. Update changelog from Conventional Commits.
4. Tag and build artifacts. Never rebuild a published tag.
5. Roll out gradually when possible (flag, canary). Watch logs and metrics.
6. Have a rollback step written down before deploying.
7. Record the release and any lessons in `memory/MEMORY.md`.

Ask the user before any push, tag or deploy.
