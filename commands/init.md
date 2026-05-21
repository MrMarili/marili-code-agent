---
name: init
description: Initialize a new project — language, UI, client-server, testing decisions and scaffold
---

# /init — Project Initialization

Run the full project initialization workflow defined in the `project-init` skill.

## Instructions

1. Read and follow [skills/project-init/SKILL.md](../skills/project-init/SKILL.md) step by step.
2. Communicate with the user in Hebrew.
3. Do **not** write feature code — only gather decisions, create `.cursor/project-config.json`, and scaffold basics (README, .gitignore, folder structure, test config).
4. Stop after each decision step and wait for user approval before continuing.

## Trigger

Use when the user runs `/init` or starts a new project and needs to establish stack and architecture decisions.
