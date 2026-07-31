# Clarifying an underspecified skill

Ask only when the answer changes behavior and cannot be inferred safely. A useful brief usually identifies:

- the intent that should retrieve the skill;
- the workflow or decision it adds;
- the available inputs and expected result;
- whether invocation is manual-only or semantic;
- consequential failure or safety behavior.

Do not turn this list into a questionnaire. Resolve several gaps with one high-leverage question when possible, and keep a round to at most three questions.

## Defaults when the user delegates

- Choose a short kebab-case name.
- Allow semantic invocation unless the action is destructive, expensive, or explicitly manual.
- Inherit the session model unless the skill has a stable reason to require another model or effort level.
- Start with one `SKILL.md`; add reference files only when they improve progressive disclosure.
- Match the user's established workflow preferences from `~/.claude/CLAUDE.md`.

State any default that materially affects use. Do not force the user to decide cosmetic structure.

## Prior-art signals

Prefer an existing implementation when it carries domain knowledge or a maintained interface. Relevant known sources include:

- `anthropics/skills` for official skill patterns;
- `garrytan/gstack` for the installed engineering workflows;
- `blader/Claudeception` for debugging-memory extraction;
- the installed Firecrawl plugin for scraping and crawling workflows.

If the workflow is personal and already clear, draft it directly. Do not ask for a link or search the web merely to complete a checklist.
