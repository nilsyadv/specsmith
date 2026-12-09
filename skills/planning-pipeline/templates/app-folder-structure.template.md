# App Folder Structure

> OPTIONAL. Fill this in only if you already have a folder structure in mind.
> - Leave the file blank or delete it: the Structure Architect agent drafts one from your requirements, and you approve it.
> - Fill it in: the Structure Reviewer checks it against your requirements, lists any issues with suggested fixes, and YOU decide. Your structure is never rewritten without your approval.
> - Keep the headings exactly as they are. Unsure about a part? Write `TBD`.

## 1. Architecture type
- Style (monolith | microservices | modular monolith | TBD):

## 2. Language and framework
- Language(s):
- Framework(s):

## 3. Services or modules
> One row per service (microservices) or module (monolith).

| Name | Responsibility (one line) | Owns data? (yes/no) | Talks to |
|---|---|---|---|
| | | | |

## 4. Folder tree
> Draw the tree. After each folder write ` # purpose` in a few words.

```text
project-root/
├── src/              # application code
│   ├── ...           # ...
├── tests/            # automated tests
├── docs/             # documentation
└── deploy/           # deployment files
```

## 5. Naming rules
- Folders:
- Files:
- Test files:

## 6. Layer rules
> Which folder may use which? Example: "controllers may call services; services may call repositories; nothing may call controllers".

## 7. Shared code, config and deployment
- Shared code location:
- Config / environment files:
- Docker / CI / deploy files:
- Database migrations:

## 8. Anything else
