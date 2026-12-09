---
name: devops-deployment
description: Language-agnostic build, config and deployment rules - config from environment, no hard-coded secrets, reproducible build and run, health endpoints, migrations on deploy, rollback, environment parity, dependency pinning, least privilege. Use when touching config, build, release or runtime setup.
---

# DevOps and deployment

## Rules
1. **Config from the environment.** Settings, hosts and credentials are read from environment or a secret manager. Nothing environment-specific in code.
2. **No hard-coded secrets or hosts.** Never commit them. Provide an example config with fake values.
3. **Reproducible build and run.** One documented command to build, one to run, one to test. A fresh checkout works with only the documented prerequisites.
4. **Pin dependencies.** Lock versions so builds repeat; update on purpose and review changes.
5. **Containers and pipelines only when the approved design names them.** Do not add Dockerfiles, CI files or infra code on your own; ask.
6. **Health endpoints.** Provide liveness and readiness for the deployer to use (see scalability-reliability).
7. **Migrations on deploy.** Run schema migrations as a defined, ordered step; they must be forward-safe so old and new versions can overlap (see database-design).
8. **Think about rollback.** Before release, state how to go back: previous version, data compatibility, feature flag or switch off.
9. **Environment parity.** Dev, test and production differ only in config and scale, not in code paths or services used.
10. **Least privilege.** Run with a non-admin identity and minimal permissions for tokens, roles and file access.

## Release hygiene
- Build once, promote the same artifact through environments.
- Record what version is running and how it was built.
- Never print secrets in build or deploy logs.

## Config handling
- Validate required config at startup and fail fast with a clear message that names the missing key, not its value.
- Document every setting: name, meaning, default, required or optional.

## Checklist
- [ ] All config from environment; no secrets or hosts in code
- [ ] One documented command each to build, run and test
- [ ] Dependencies pinned
- [ ] Container or pipeline files only if the design names them
- [ ] Health endpoints and migration step defined
- [ ] Rollback plan stated
- [ ] Least privilege and environment parity checked
