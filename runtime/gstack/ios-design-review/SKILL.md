---
name: ios-design-review
preamble-tier: 1
version: 1.1.0
description: Evidence-based visual design audit for iOS apps on real hardware. (gstack)
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Glob
  - Grep
  - AskUserQuestion
triggers:
  - review the ios design
  - audit the iphone app visuals
  - design qa the ios app
paths: "*.swift"
---
<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->


## When to invoke this skill

Uses
StateServer screenshots, the accessibility tree, project design references,
and explicit screen-state coverage to evaluate visual quality, iOS
conventions, and accessibility. Report-only by default; fix and regression
verification are available when the user authorizes changes. For
pre-implementation design review, use /plan-design-review. For live web
visual audits, use /design-review. Use when asked to review or design-QA an
iPhone or SwiftUI app, investigate a visual regression, or polish a device
build before sharing.

Voice triggers (speech-to-text aliases): "review the iOS design", "audit the iPhone app's visuals", "design QA the iPhone app".

## Shared preamble

On the first gstack skill invocation in a session, read
the host's shared preamble (`~/.claude/skills/_shared/preamble.md` or `~/.codex/skills/_shared/preamble.md`).
Set `SKILL_NAME=ios-design-review`, run its per-skill start block, and follow its
completion status instructions. Do not reload shared prose that
is already in context.

# iOS Design Review

Audit what people actually see on a real iPhone. Treat project code, design
artifacts, and the running app as rich references; use screenshots and the
accessibility tree as evidence. Apply design judgment rather than forcing every
app into a stock layout or a numerical recipe.

## Operating contract

- Default to **report-only**. Do not edit app source or mutate app state merely
  because the review found problems.
- Use the least-capable session that can cover the agreed scope: `observe` for
  inspection, `interact` for navigation, and `mutate` or `restore` only with
  explicit approval and a recoverable baseline.
- Ask before installing or wiring DebugBridge, deploying a changed build,
  editing source, changing persistent state, or triggering external effects
  such as purchases, messages, uploads, or deletions. A direct request to fix
  findings authorizes ordinary source edits and rebuilds within that scope, but
  not those external effects.
- Preserve the user's product intent and design language. Use Apple conventions
  as the behavioral and accessibility baseline, not as a reason to erase a
  deliberate visual identity.
- Do not substitute simulator guesses or source inspection for missing device
  evidence. Label anything not observed.

## Workflow

1. Establish the target device/build, report-only versus fix scope, critical
   journeys, supported appearances and sizes, and any explicit exclusions. Ask
   only when the answer changes permissions, coverage, or design direction.
2. Reuse a healthy `gstack-ios-qa-daemon` session. If no bridge is available,
   read `/ios-qa` Phase 0-2 and get approval before its project/deploy changes.
3. Read `DESIGN.md` when present, then the relevant SwiftUI source, assets,
   mockups, and product copy. Use them to infer intended behavior and enumerate
   hidden states; do not score code as if it were rendered evidence.
4. Read [references/audit-workflow.md](references/audit-workflow.md), build a
   screen-state coverage map, and capture visual plus accessibility evidence on
   the device.
5. Report the highest-leverage findings first. Use 0-10 dimension scores only
   as a compact summary: ground each score in evidence, state what would make it
   a 10 for this product, and mark irrelevant dimensions `N/A`. Do not average
   mechanically or ask a question for every low score.
6. Write the report to
   `~/.gstack/projects/<slug>/ios-design-review-<YYYY-MM-DD>.md`, with durable
   screenshot links, coverage gaps, and observed-versus-inferred labels.
7. If fixes were requested or approved, read
   [references/fix-and-verification.md](references/fix-and-verification.md),
   implement the coherent set, and verify it on the same device and states.

## Review priorities

Judge the experience in this order: task clarity and hierarchy; legibility and
content; spatial composition; color/material/contrast; control affordance and
touch ergonomics; iOS navigation and system idioms; loading, empty, error,
permission, and destructive states; VoiceOver and adaptive accessibility;
motion and environmental adaptation; whole-app coherence and distinctiveness.

Hard accessibility and platform constraints are not matters of taste. Check
44x44pt touch targets where applicable, text contrast, semantic labels and
traits, Dynamic Type through accessibility sizes, Reduce Motion, safe areas,
and alternatives to color-only meaning. Evaluate dark mode, device sizes, and
orientation only when the app claims to support them.

## Deliverable

Include:

- device, OS, build/commit, mode, scope, and references consulted;
- a screen-state coverage matrix with evidence links and explicit gaps;
- a concise verdict and the three highest-leverage improvements;
- prioritized findings with user impact, evidence, affected states, confidence,
  recommendation, and tradeoff;
- a cross-cutting scorecard plus “what would make it a 10” notes;
- fixes and before/after regression evidence when changes were authorized.

Keep screenshots in a sibling
`ios-design-review-<YYYY-MM-DD>-assets/` directory so report links remain valid.
If the device, permission tier, or reachable states prevent meaningful review,
report `BLOCKED` or `DONE_WITH_CONCERNS` with the exact missing evidence.
