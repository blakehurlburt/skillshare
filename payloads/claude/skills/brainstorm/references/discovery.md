# Discovery: prior context and landscape

Run only the sections that can change the design. This phase supports the conversation; it should not take it over.

## Project identity and prior designs

Resolve the project slug using the installed gstack helper, then list recent design docs under `~/.gstack/projects/$SLUG/`. If relevant docs exist, show titles and dates. Read only the docs with plausible overlap.

Use git context when a repo exists:

- recent commits for current direction;
- current diff summary for work already underway;
- focused code search for patterns the idea could reuse.

Do not infer that a new idea must fit accidental scaffolding in an otherwise empty repo.

## Prior learnings

Read the `cross_project_learnings` setting with `gstack-config` and search learnings with `gstack-learnings-search`.

If the setting is unset, explain once that cross-project search stays local and can help a solo developer, while project-scoped search avoids client-context contamination. Ask the user to enable cross-project search or keep it project-scoped, then **STOP**. Persist the answer with `gstack-config` and resume.

When a relevant learning affects the analysis, make the provenance visible:

```text
Prior learning applied: [key] (confidence N/10, from [date])
```

Ignore stale or generic learnings.

## Related-design discovery

After the first substantive problem answer, extract a few discriminative concepts and search prior design docs for overlap. If a match is meaningful, report its title, author/date, branch, and one-line overlap. Ask whether to build on it or start fresh, then **STOP**. Proceed silently when no useful match exists.

## Landscape awareness and privacy

Before any external search, ask permission. Explain that only generalized category terms will be sent, never a proprietary name, customer name, or stealth mechanism. If the user declines, use local and in-distribution knowledge only.

Use the configured search/scraping tools according to the workspace's `AGENTS.md`; do not duplicate their operating instructions here. Search a small number of high-value queries:

- startup mode: current approaches, common failure patterns, and why the incumbent workflow succeeds or fails;
- builder mode: existing solutions, open-source components, and current best examples.

Prefer recent primary sources for changing technical facts. Read enough to understand the dominant approach, not enough to produce a generic survey.

Synthesize three layers:

1. What is established or obvious in this space?
2. What are current sources emphasizing?
3. Given this user's evidence, where might the conventional approach be wrong here?

Name a genuine inversion as:

```text
EUREKA: Most approaches assume [assumption]. Here, [specific evidence] suggests otherwise, so [design implication].
```

Do not manufacture a eureka. When the conventional approach fits, say so briefly and build on it.
