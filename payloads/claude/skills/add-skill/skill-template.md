# Skill template

## Frontmatter

```yaml
---
name: <kebab-case-name>
description: |
  <A compact semantic retrieval contract: what the skill does, when it should
  activate, and the nearby intent it does not own when ambiguity is likely.>
---
```

Use only fields supported by the current runtime. Validate the finished frontmatter against a working installed skill or current documentation when uncertain.

### Optional fields

| Field | Set when |
|---|---|
| `model` and `effort` | A stable capability, cost, latency, or reasoning requirement justifies overriding the session. Otherwise inherit. |
| `paths` | File scope is part of retrieval, such as a language-specific skill. |
| `context: fork` | The workflow generates substantial intermediate context that the caller does not need. |
| `disable-model-invocation: true` | The action is destructive, expensive, or must be explicitly authorized. |
| `user-invocable: false` | The skill is a passive semantic guide and should not appear in the slash menu. |
| `argument-hint` and `arguments` | Positional arguments are a genuine part of the invocation interface. |
| `agent` or `hooks` | The workflow actually needs supported agent or lifecycle behavior. |

## Body shape

Omit sections that do not add behavior. Keep the entry file small because it remains in context once loaded.

```markdown
# <name>

## Process

<Define the sequence, decision points, outputs, and failure behavior.>

## References

<Map optional detail to the condition that requires it.>

## Notes

<Keep only non-obvious constraints and cross-links.>
```

## Authoring guidance

- Write imperatively and omit backstory, generic programming knowledge, and repeated tool documentation.
- Preserve user-specific opinions, safety boundaries, and non-obvious failure modes. Express context-dependent preferences as goals or decision criteria instead of universal bans.
- Give the workflow an expressive interface: name what information is available, what outcome to produce, and where judgment or user input is required.
- Use short, unambiguous kebab-case names and absolute `~/.claude/...` file references.
- Put substantial branch-specific instructions, rubrics, templates, or domain references in separate files. Map each reference to its loading condition in `SKILL.md` and call it out at the relevant step.
- Treat `~/.skillshare/runtime/gstack/` as read-only. Customize a gstack workflow through a top-level wrapper that reads the source skill by absolute path.
