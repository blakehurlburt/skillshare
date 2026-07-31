# Live audit playbook

Read this when the live review begins. `/browse` owns browser setup and command syntax;
use its help when an exact command shape is needed.

## Prepare

1. Resolve the target, scope, depth, and auth state from the request and repo.
2. Invoke `/browse`. Preserve its current session and inspect its mode before changing
   browser state. In a connected real-browser session, reuse existing auth rather than
   importing cookies.
3. Resolve the repo slug and create the audit artifact directory named in `SKILL.md`,
   with a `screenshots/` child.
4. Record branch, commit, target URL, viewport, color scheme, and relevant feature flags
   so evidence can be reproduced.
5. If diff-aware, inspect the branch diff only far enough to map changed files to
   routes and states. Do not let source familiarity pre-bias the first visual pass.

If authentication is required, use the browser skill's handoff. Do not expose cookies,
tokens, storage values, or credentials in reports or screenshots.

## First impression

Open the entry page, wait only for the meaningful settled state, and capture a full-page
desktop screenshot. Inspect it before opening source or design tokens. Record:

- what the product appears to be and whether that matches its intended job
- the first three visual anchors and whether their order is truthful
- areas whose purpose cannot be named immediately
- the one-word gut reaction and the evidence that produced it

Narrate as a real user encountering specific elements, positions, weight, and delays.
Avoid generic praise or critique.

## Infer the system

Use the browser's inspection interface to sample computed fonts, type sizes, weights,
colors, spacing, radii, headings, control dimensions, focus treatment, and motion.
Prefer built-in inspection commands. Use page JavaScript only when the interface cannot
express the query, and keep it targeted to the claim.

Describe the system actually rendered, including inconsistency and frequency. Compare
it with `DESIGN.md` when present. Do not flag mere token count without checking whether
the values serve distinct semantic roles.

## Choose representative pages and states

Follow the primary journey first, then sample pages that exercise meaningfully different
layouts and components. Include deep-linked states so navigation and orientation are
tested away from the homepage. For each page:

- capture an annotated or otherwise locatable screenshot
- inspect mobile, tablet, desktop, and wide compositions where layout changes
- run the trunk/orientation test
- inspect console errors and performance when relevant
- note systemic findings once, with evidence from representative occurrences

Risk should drive state coverage. Forms need keyboard, validation, error, disabled, and
success states. Data screens need loading, empty, dense, long-content, filter, and
failure states. Overlays need small-screen, focus trap, dismissal, and background
scroll checks. Theme-aware products need both themes. Motion-heavy work needs reduced
motion. Do not pretend a state was reviewed when it could not be reached safely.

## Walk key flows

Exercise two or three important flows in a standard review, more when deep coverage
requires it. After each meaningful action, re-inspect visible state and the evidence
that proves success or failure. Pay attention to:

- whether the next choice is obvious before interaction
- latency and loading feedback
- focus movement and keyboard continuity
- validation timing and error proximity
- URL/history behavior where state should be shareable or recoverable
- navigation location after transitions
- goodwill lost or restored across the sequence

Do not complete purchases, publish content, delete remote data, change permissions, or
perform another consequential action without exact authorization for the target and
effect. Safe inspection should stop before that boundary.

## Record evidence

Write findings incrementally. Screenshots should show the relevant state and, where
needed, annotations that make the target unambiguous. View every saved image. A finding
may use runtime text, an accessibility snapshot, console/network output, or performance
data in addition to the screenshot.

Avoid false precision. A contrast ratio or measured duration can be exact; a goodwill
score or grade is judgment. Distinguish the two.

## Report and baseline

The report should contain:

- target, scope, environment, and states covered
- first impression and inferred design system
- overall and category grades with concise reasons
- findings ordered by impact, each with evidence and acceptance condition
- cross-page patterns and quickest high-value improvements
- inaccessible or untested states and the reason
- regression comparison when a compatible baseline exists

Store the detailed report beside its screenshots. A baseline JSON should identify the
date, URL, commit, scope, viewports/states, overall grade, AI-slop grade, category
grades, and stable finding IDs. Update it only after enough equivalent coverage to make
the next comparison honest.

At the audit-only boundary, present the report and ask whether the user wants selected
findings fixed. Do not turn an inspection request into source changes by implication.
