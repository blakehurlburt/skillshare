# Updating CLAUDE.md with durable preferences

Use this branch only when the user explicitly establishes a preference or project fact that should influence future work beyond the new skill. Update `~/.claude/CLAUDE.md`.

## Where things go

| Section | Put this here |
|---|---|
| **About me** | User facts, projects, stack, deploy targets, and process taste |
| **Workflow conventions** | Routing rules, tool preferences, and reusable workflow defaults |
| **gstack** | Non-obvious installation or composition facts |
| **Skills installed** | Flat roster only: add `/<name>` alphabetically without a description |

## Guidance

- Keep `CLAUDE.md` lightweight. Record user-specific defaults and non-obvious gotchas, not facts discoverable from the repository or general best practices.
- Do not duplicate a skill's frontmatter or workflow. The roster is the only global skill inventory.
- Prefer tightening an existing sentence or section over adding a new policy block.
- Put skill-specific behavior in that skill, and leave one-off choices in the conversation.
- Confirm any inferred or materially broad new preference before saving. An explicit user instruction needs no second confirmation.
