---
name: add-skill
description: |
  Create or deliberately codify a recurring workflow as a Claude Code skill, with overlap protection and a quality review. This is the user-initiated counterpart to /claudeception. Use for requests such as "add a skill", "make a skill for this", "turn this into a slash command", or "let's codify this workflow".
model: Codex-opus-4-8
effort: xhigh
---

# add-skill

## Principles

- Encode Blake's opinions, non-obvious workflow knowledge, and durable constraints. Omit generic advice the model already knows.
- Prefer a small guide with expressive inputs, outputs, decisions, and failure behavior. Let the model use judgment for context-dependent choices.
- Compose with existing skills instead of duplicating them.
- Use absolute paths for file references in skill bodies.
- Treat `~/.skillshare/runtime/gstack/` as read-only. Put custom behavior in a top-level wrapper skill.
- Keep the `CLAUDE.md` skill roster flat; frontmatter owns retrieval semantics.

User-wide context lives in `~/.claude/CLAUDE.md`; do not copy it into a skill.

## Reference files (load on demand)

| File | When to read it |
|---|---|
| `~/.claude/skills/add-skill/interrogation.md` | The brief lacks a consequential detail |
| `~/.claude/skills/add-skill/overlap-options.md` | An existing skill materially overlaps |
| `~/.claude/skills/add-skill/skill-template.md` | Before drafting |
| `~/.claude/skills/add-skill/grading-rubric.md` | Before saving |
| `~/.claude/skills/add-skill/claude-md-update.md` | The user stated a durable preference that belongs in `CLAUDE.md` |
| `~/.claude/skills/add-skill/model-upgrade.md` | The request is to update skills for a newly released model |

Load only the references needed for the current branch.

## Workflow

1. **Define the contract.** Infer the name, trigger intent, inputs, outcome, invocation mode, and important failure behavior from the conversation. If a missing choice would materially change the skill, read **`~/.claude/skills/add-skill/interrogation.md`** and ask only what is needed. If the user delegates the choice, use sensible defaults and state them.

2. **Check for prior art and overlap.** Inspect frontmatter and likely trigger terms under `~/.claude/skills/`, `~/.skillshare/runtime/gstack/`, and `~/.skillshare/runtime/lib/`. Search external sources when the user provides one or a known implementation is likely to improve the result. Do not make external research a ritual for a simple, personal workflow.

3. **Resolve material overlap.** If another skill could own the same request or would be displaced, read **`~/.claude/skills/add-skill/overlap-options.md`**. Get the user's decision before replacing, moving, or changing the semantics of an existing skill.

4. **Draft.** Read **`~/.claude/skills/add-skill/skill-template.md`**, then write the smallest skill that preserves the intended behavior. Put branch-specific detail in references loaded at the point of need.

5. **Review and revise.** Read **`~/.claude/skills/add-skill/grading-rubric.md`**. Fix clear quality issues directly. Ask the user only when a fix changes scope, safety, invocation, or another meaningful preference.

6. **Install.** Save the skill at `~/.claude/skills/<name>/SKILL.md`. Update the alphabetized "Skills installed" roster in `~/.claude/CLAUDE.md` without adding a description.

7. **Record durable preferences when warranted.** If the user explicitly established a reusable preference, read **`~/.claude/skills/add-skill/claude-md-update.md`** and update `CLAUDE.md`. Skip one-off implementation choices.

8. **Validate.** Check frontmatter, referenced paths, directory boundaries, and any scripts or assets. Confirm that the description retrieves the intended prompts without colliding with sibling skills.

9. **Finish.** Summarize what was installed and tell the user to restart Claude Code so the new skill is indexed.

## Notes

- For a gstack alias, follow the existing `/brainstorm` or `/second-opinion` wrapper pattern. Remove an old top-level alias only with the user's approval.
