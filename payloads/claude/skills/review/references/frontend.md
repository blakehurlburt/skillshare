# Frontend

Use this rubric when the diff changes rendered UI, interaction, client state, browser-side data
handling, styles, assets, or frontend build behavior. Read the project's design system or UI
guidance first when present; local intent outranks generic taste.

## User-visible state and behavior

Trace loading, success, empty, partial, stale, offline, and error states. Check whether repeated
clicks, navigation, cancellation, optimistic updates, or out-of-order responses can show or persist
the wrong state. Verify that client checks are backed by server enforcement when security or data
integrity depends on them.

Inspect forms and interactions for lost input, duplicate submission, misleading success messages,
unrecoverable errors, and state that diverges across components. A finding should name the user
action and visible consequence.

## Accessibility and semantics

Review semantic elements, accessible names, keyboard operation, focus order and restoration, visible
focus, validation messages, contrast, motion preferences, and dynamic announcements where the
changed interaction needs them. Account for abstractions and component-library behavior before
claiming a missing attribute or state.

## Layout and design consistency

Compare typography, spacing, color, density, hierarchy, and interaction states with neighboring UI
and any design reference. Look for fixed dimensions that fail at supported viewports, unreadable
line lengths or text sizes, clipped content, unsafe-area issues, and missing hover, focus, disabled,
or pressed states.

Treat subjective taste as a suggestion, not a defect, unless the change violates an explicit design
rule or produces a concrete usability problem. Code-only uncertainty that depends on rendering
should be labelled for visual verification.

## Browser security and performance

Trace untrusted content into HTML, URLs, styles, storage, messages, and navigation. Read
[security and LLM trust](security-llm.md) when an escape hatch or trust boundary is present.

Tie performance findings to a concrete path: avoidable request waterfalls, unbounded rendering,
unstable references causing expensive churn, repeated layout reads and writes, oversized assets,
or production dependencies that materially change the bundle. Confirm what the framework or build
tool already optimizes.

## Evidence standard

Cite the component and state transition, DOM or style rule, and relevant design-system or framework
behavior. Recommend visual or interaction verification at the viewport, input method, and state that
could fail. Do not convert a pattern preference into a merge-blocking finding.
