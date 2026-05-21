---
name: project-init
description: Structured workflow for initializing new projects — language, UI, client-server, testing decisions, config file, and scaffold. Use when running /init or starting a new project.
---

# Project Init Skill

## When to Use

- User runs `/init`
- User starts a new empty project and needs stack decisions
- `.cursor/project-config.json` does not exist and architectural choices are needed

## Workflow

Execute these steps **in order**. Stop after each decision step and wait for user choice. Communicate in Hebrew.

### Step 0 — Context

Ask the user:

- What is the project goal?
- Who are the users?
- Is there a deadline or MVP scope?

Summarize their answers before proceeding.

### Step 1 — Language / Stack

Present 2–4 relevant options based on context. Example options:

| Option | Pros | Cons |
|--------|------|------|
| TypeScript/Node | Type safety, large ecosystem, shared types with frontend | Build tooling overhead |
| Python | Fast prototyping, ML/data libraries | Slower runtime, typing optional |
| Go | Performance, simple deployment | Less frontend tooling |
| Rust | Maximum performance, memory safety | Steeper learning curve |

Add or remove options based on project needs. End with recommendation and: **"אנא בחר/י לפני שאמשיך."**

### Step 2 — UI Platform

Present options (skip if CLI-only or backend-only):

| Option | Pros | Cons |
|--------|------|------|
| Web (React/Next) | Fast deployment, no install, SEO | No native APIs |
| Electron | Cross-platform desktop, web skills | Large bundle, memory usage |
| React Native/Expo | Mobile iOS+Android, OTA updates | Native module complexity |
| Tauri | Small desktop bundle, Rust backend | Newer ecosystem |

End with recommendation and wait for choice.

### Step 3 — Client-Server Architecture

Present options relevant to the stack:

| Option | Pros | Cons |
|--------|------|------|
| REST | Simple, universal, cacheable | No built-in types, over/under-fetching |
| GraphQL | Flexible queries, single endpoint | Complexity, caching harder |
| tRPC | End-to-end type safety (TS) | TS-only stack |
| Supabase (Edge Functions + RLS) | Auth, DB, realtime, RLS built-in | Vendor lock-in |
| WebSockets | Real-time bidirectional | Connection management, scaling |

End with recommendation and wait for choice.

### Step 4 — Testing Strategy

Based on chosen stack, recommend:

- **Unit test runner**: Jest, Vitest, pytest, go test, etc.
- **E2E framework**: Playwright, Detox, Cypress, etc. (if UI exists)
- **CI**: GitHub Actions template suggestion

Confirm with user before proceeding.

### Step 5 — Create Project Config

Write `.cursor/project-config.json` in the project root:

```json
{
  "projectName": "<from user>",
  "language": "<chosen>",
  "ui": "<chosen or null>",
  "clientServer": "<chosen>",
  "testing": {
    "unit": "<runner>",
    "e2e": "<framework or null>"
  },
  "decisions": [
    { "topic": "language", "choice": "...", "reason": "..." },
    { "topic": "ui", "choice": "...", "reason": "..." },
    { "topic": "clientServer", "choice": "...", "reason": "..." },
    { "topic": "testing", "choice": "...", "reason": "..." }
  ],
  "createdAt": "<ISO date>"
}
```

Validate against [templates/project-config.schema.json](../templates/project-config.schema.json).

### Step 6 — Basic Scaffold

Create only structural files — no feature implementation:

- `README.md` — project name, goal, stack summary
- `.gitignore` — appropriate for chosen stack
- Folder structure matching stack conventions
- Test config file (e.g., `jest.config.js`, `vitest.config.ts`, `pytest.ini`)
- Optional: minimal CI workflow stub (`.github/workflows/test.yml`)

**Do not implement features.** Tell the user initialization is complete and they can now request features.

## Output Template (Final Message)

```markdown
## אתחול פרויקט הושלם

**פרויקט**: [name]
**Stack**: [language] | [ui] | [clientServer]
**Testing**: [unit] + [e2e]

נוצר: `.cursor/project-config.json`

### מבנה תיקיות
[list folders created]

### השלב הבא
תאר/י את הפיצ'ר הראשון שתרצה/י לממש.
```
