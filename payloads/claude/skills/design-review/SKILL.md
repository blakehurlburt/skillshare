---
name: design-review
preamble-tier: 4
version: 3.0.0
description: >
  Audit a rendered web interface with a senior product designer's eye, document
  visual and interaction problems with screenshot evidence, then fix and re-verify
  approved findings. Use for visual QA, design polish, responsive review, design
  regressions, or “does this look good?” Use /plan-design-review for a design plan
  that has not been implemented yet.
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Glob
  - Grep
  - AskUserQuestion
  - WebSearch
triggers:
  - visual design audit
  - design qa
  - fix design issues
---
<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->

# design-review

## Activate the shared preamble

Once per session, set `SKILL_NAME=design-review`, read
`~/.claude/skills/_shared/preamble.md` in full, run its per-skill bash block,
and follow its directives. On later invocations in the same session, do not reload it.

## Contract

Judge the rendered product first, as both a senior product designer and the person
trying to use it. Find what feels unclear, generic, inconsistent, inaccessible, slow,
or unfinished. Every material finding needs visual or observed runtime evidence and a
specific remedy. When fixes are authorized, change only what the finding requires and
prove the result in the browser.

Preserve the product's own design language. A repo design document and explicit user
taste outrank this skill's defaults. The skill's taste is still deliberately strong:
typography, hierarchy, spacing, restraint, and mobile composition should look chosen,
not inherited from a starter template.

## Load context only when it becomes relevant

- Before evaluating the first page, read [references/design-taste.md](references/design-taste.md).
- When beginning the live audit, read [references/audit-playbook.md](references/audit-playbook.md).
- Read [references/fix-and-verify.md](references/fix-and-verify.md) only after source
  changes are authorized.
- For browser commands and authentication handoff, invoke `/browse`, read its skill in
  full, and use its interface. Do not copy its command catalog into this skill. Never
  use `mcp__claude-in-chrome__*` for interactive browsing.
- Discover optional design/mockup tooling from its own help or skill only when a
  finding benefits from a target mockup.

## Establish the job

Infer these from the user's request and local context:

- target URL or affected local route
- review scope
- audit depth: quick, standard, deep, diff-aware, or regression
- authenticated states that are in scope
- whether the user asked for findings only or also authorized fixes

Use judgment rather than forcing a setup interview. Ask only when a missing target,
credential handoff, or consequential scope choice blocks useful work.

Depth defaults:

- **Quick:** the entry page and two important destinations.
- **Standard:** the main journey and enough distinct pages to expose the system,
  usually five to eight.
- **Deep:** broad pre-share coverage, usually ten to fifteen pages plus edge states.
- **Diff-aware:** when no URL is supplied on a feature branch, map the branch diff to
  affected routes and audit those routes on the running app.
- **Regression:** compare against the latest compatible design baseline.

If no URL can be inferred on the default branch, ask for one. If the app is not
running, report the exact missing prerequisite instead of inventing a setup flow.

Look for `DESIGN.md`, `design-system.md`, or an equivalent project reference. Read it
when present. If none exists, infer the rendered system and offer to save `DESIGN.md`;
write it only with user approval.

Inspect `git status` before any source edit. A dirty tree does not block a read-only
audit. It does block edits that overlap user work or prevent clean attribution: name
the overlap and ask how the user wants it handled. Never commit or stash their existing
changes on your own.

## Audit loop

1. Capture an unprimed first impression before reading source. State what the page
   communicates, where the eye goes, and what feels trustworthy or confusing.
2. Infer the rendered design system: typography, color, spacing, shape, component and
   motion patterns. Compare it with the project's stated system when one exists.
3. Walk the pages and user journeys in scope. Inspect after every meaningful state
   change; a click alone is not proof.
4. Cover responsive compositions and relevant interaction states. At minimum sample
   mobile, tablet, desktop, and wide desktop where layout changes. Include keyboard,
   focus, reduced-motion, loading, empty, error, long-content, and dark-mode states
   when the product exposes them or the reviewed change can affect them.
5. Check runtime evidence appropriate to each claim: screenshots, visible state, URL,
   accessibility tree, console/network errors, and perceived/performance data.
6. Record findings as they are discovered, then synthesize them across pages. Prefer a
   small set of well-proven issues over a long checklist of guesses.

After every saved screenshot, inspect the image with the available image-viewing tool.
Responsive captures are evidence only after each image has been viewed. Store audit
artifacts under:

`~/.gstack/projects/$SLUG/designs/design-audit-YYYYMMDD/`

Keep screenshots and generated mockups there, outside the product repo. A concise
repo-local report may be created only when that is consistent with the user's request
and repository conventions.

## Findings

Each finding should carry enough structure to drive a fix without a canned prose
template:

- stable ID, page/state, severity, and design category
- precise observation and user impact
- screenshot or runtime evidence
- likely remedy and acceptance condition
- status: open, deferred, verified, best-effort, or reverted
- files and commit SHA after a fix

Severity is contextual:

- **High:** obscures purpose or action, breaks navigation or accessibility, harms
  trust, or fails an important viewport or flow.
- **Medium:** causes recurring friction or makes the product feel inconsistent.
- **Polish:** noticeable craft debt with little task impact.

Defer issues outside source control or outside approved scope. Always call out the
three to five fastest high-value improvements, but do not let “quick wins” displace a
more important structural problem.

## Fix gate

If the user asked only for an audit, stop after the report and offer to fix selected
findings. If they explicitly asked to fix design issues, that authorizes in-scope source
edits; do not ask again for each routine fix. Ask before:

- changing product direction or copy meaning rather than presentation
- expanding to routes or components outside the agreed scope
- touching user changes in a dirty tree
- making a consequential external action
- continuing after a fix regresses another state or the safe remedy is genuinely
  ambiguous

Once authorized, read [references/fix-and-verify.md](references/fix-and-verify.md) and
work findings in impact order.

## Completion

Re-audit affected pages after the last fix. Report:

- baseline and final design grades, with any regression called out
- findings by status and the evidence used to verify fixes
- responsive and accessibility states actually covered
- deferred work and why it remains
- commits made and files changed
- one PR-ready summary sentence

Write or update the regression baseline when the audit had enough comparable coverage.
If `TODOS.md` exists, add approved deferred findings and annotate fixed entries without
rewriting unrelated content.

Run the shared preamble's completion telemetry, then return its required completion
status. Do not claim DONE when screenshots were not inspected or a material state could
not be verified; use DONE_WITH_CONCERNS and name the gap.
