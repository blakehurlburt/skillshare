# Model upgrade procedure

Read this only when the user asks to update existing skills for a newly released model.

## Default stance

- Inherit the session model unless a skill has a stable capability, cost, latency, or reasoning reason to override it.
- Do not bulk-replace model IDs based only on release order.
- Treat a model release as a prompt to reassess old constraints, examples, repeated guidance, and context layout as well as frontmatter.
- Preserve explicit safety rules, user opinions, and workflow semantics.

## Procedure

1. **Establish the target guidance.** Read the primary release notes and current frontmatter documentation. Identify behavioral changes relevant to skills, supported model IDs, effort levels, and compatibility constraints.

2. **Inventory explicit overrides.** Find `model:` and `effort:` fields under `~/.claude/skills/`, excluding `~/.skillshare/runtime/gstack/`. Group them by the reason for the override, not merely by the old model ID.

3. **Review each affected skill.** Read the complete `SKILL.md` and any references needed for its workflow. Decide whether to:
   - remove the override and inherit;
   - select a supported model because the original requirement still applies;
   - leave the override unchanged;
   - simplify instructions that the new model can handle through judgment;
   - move branch-specific detail into on-demand references.

4. **Keep authoring guidance current.** If the default policy or supported schema changed, update `~/.claude/skills/add-skill/skill-template.md` and `~/.claude/skills/add-skill/grading-rubric.md`. Keep this file about decision criteria rather than a snapshot of model names.

5. **Apply scoped edits.** Do not edit `~/.skillshare/runtime/gstack/`. Avoid blind search-and-replace when skills have different requirements. Preserve user changes and unrelated content.

6. **Validate.** Parse or inspect every changed frontmatter block, resolve every referenced path, and exercise representative skills from each distinct configuration. If the runtime rejects a model or effort value, restore a known-working configuration rather than guessing another identifier.

Report the reviewed set, each override decision, instruction simplifications, and validation evidence. Ask the user before any change that alters a skill's public purpose or invocation semantics.
