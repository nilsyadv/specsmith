---
description: Create the input/ folder with the requirement and folder-structure templates for the user to fill in
---

Prepare the project for planning. Load skill `planning-pipeline`. The templates are in `${CLAUDE_PLUGIN_ROOT}/skills/planning-pipeline/templates/`; read them from there.

1. Create `input/` in the project root if missing.
2. Copy `app-requirement.template.md` to `input/app-requirement.md` and `app-folder-structure.template.md` to `input/app-folder-structure.md`. If a target already exists, show it and ask before overwriting. Never overwrite silently.
3. Create `docs/design/` and copy `state.template.md` to `docs/design/STATE.md` if absent.
4. Tell the user, in plain words:
   - `input/app-requirement.md` is **required**. Fill every section; write `TBD` for anything unknown, because nothing is guessed.
   - `input/app-folder-structure.md` is **optional**. Fill it if you already have a structure. Leave it blank and the agents will draft one for you to approve.
   - When ready, run `/specsmith:plan-start`.
5. Do not start planning. Do not fill any of the template's content yourself.
