# Skill grading rubric

Review the whole skill directory, then revise clear defects before saving. Score one point per axis. A score of 8/10 is ready; below that, iterate or reconsider the scope. Ask the user only when a correction changes behavior or preference.

| # | Axis | Pass condition |
|---|---|---|
| 1 | **Retrieval contract** | The description names the owned intent in language likely to match real prompts and distinguishes a nearby sibling when needed. |
| 2 | **Focused value** | The skill adds user-specific opinions, domain knowledge, workflow, or gotchas rather than restating general capability. |
| 3 | **Lean entry context** | `SKILL.md` contains only guidance useful on most invocations; narration and repeated tool instructions are absent. |
| 4 | **Progressive disclosure** | Optional detail lives in references whose loading conditions are explicit at the decision point. |
| 5 | **Expressive interface** | Inputs, outcome, decision boundaries, and any authorization points are clear without prescribing incidental mechanics. |
| 6 | **Judgment calibration** | Stable safety and quality invariants are firm; context-dependent choices leave room for surrounding evidence and user intent. |
| 7 | **Composition and overlap** | Existing implementations are reused where appropriate, and sibling trigger boundaries are coherent. |
| 8 | **Frontmatter fit** | Every field has a current, task-specific reason; model and effort inherit unless an override is justified. |
| 9 | **Failure and safety behavior** | Consequential missing input, errors, destructive actions, and escalation paths are covered in proportion to risk. |
| 10 | **Integrity** | Names, absolute references, frontmatter, scripts, and assets validate; no edit crosses a read-only boundary. |

Report the score and important judgments in the completion summary. Do not make the user approve routine wording or formatting fixes.
