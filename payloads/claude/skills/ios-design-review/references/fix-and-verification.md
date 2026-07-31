# Fix and regression verification

Read this file only when the user requested fixes or approved them after the
audit. Report-only reviews stop before this workflow.

## 1. Confirm the change boundary

A direct fix request authorizes ordinary source edits, builds, installs, and
device interactions needed to verify the named findings. Ask before:

- adding or wiring DebugBridge when it is not already part of the debug build;
- changing persistent app data with `mutate` or `restore` capability;
- triggering purchases, messages, uploads, account changes, deletions, or other
  external effects;
- expanding from local corrections into a new visual direction, design-system
  rewrite, navigation model, or product behavior.

When the desired direction is ambiguous and materially changes the product,
present a small set of product-specific options with a recommendation. Do not
interrupt for routine implementation choices that follow existing code and
design references.

Before changing anything, preserve the relevant screenshot, element tree,
device/build metadata, app state, and source revision. If state writes are
approved, save a restorable snapshot first.

## 2. Plan a coherent fix set

Trace each finding to its likely source: design token, shared component,
container layout, screen-specific view, asset, copy, or state transition. Prefer
the narrowest shared cause that fixes every affected screen without changing
unrelated product behavior.

Respect the surrounding Swift/SwiftUI idiom, existing design tokens, asset
pipeline, localization, and deployment target. Keep custom design choices when
they are intentional; repair the broken hierarchy, adaptation, semantics, or
consistency rather than replacing the interface with generic controls.

Order changes so the most foundational cause lands first. Typical dependencies
are tokens before components, components before screens, and layout before
decorative polish. Keep the audit evidence IDs attached to the corresponding
change so verification cannot drift to a different state.

## 3. Implement within scope

Make the approved edits and run the project's own formatter, build, and focused
tests when available. Treat warnings or test failures in changed areas as part
of the work. Do not modify unrelated code merely because the audit noticed it;
record it separately.

Rebuild and deploy through the existing iOS QA bridge. Do not create a second
ad-hoc device-control path or repeat low-level daemon commands already expressed
by `/ios-qa`.

## 4. Verify on the real device

For every fixed finding:

1. Reach the same state on the same device class and build configuration as the
   baseline.
2. Capture an after screenshot and matching element tree. Confirm the user-
   visible problem changed, not just the source code.
3. Compare before and after using stable evidence IDs. Record whether the result
   fully fixes, partially fixes, or does not fix the finding.
4. Re-run the original interaction that exposes the state. If state injection
   was used for visual setup, separately verify the real transition when safe.
5. Check adjacent states that share the changed code: normal/loading/empty/error,
   enabled/disabled, keyboard and scrolling, light/dark, and supported sizes.
6. Recheck VoiceOver order and semantics, 44x44pt targets, contrast, Dynamic
   Type through accessibility sizes, Reduce Motion, safe areas, truncation, and
   localization-sensitive layout where relevant.
7. Run the project's focused tests and a clean build. Record exact failures and
   distinguish regressions from pre-existing failures with evidence.

Do not declare success from a build alone. The completion gate is rendered,
semantic, and interaction evidence on hardware for the original state plus the
reasonable regression surface.

## 5. Handle regressions and report

If a fix creates a regression, return to the shared cause and revise it. After
three failed variants, stop, preserve the best evidence, and report the blocker
and recommended next move instead of continuing blind tweaks.

Update the audit report with:

- files and design primitives changed;
- before/after evidence links for each finding;
- the states and accessibility settings rechecked;
- build/test results and any pre-existing failures;
- remaining findings, coverage gaps, and intentional tradeoffs.

Use `DONE` only when every approved finding has real-device verification and the
regression checks pass. Otherwise use `DONE_WITH_CONCERNS`, `BLOCKED`, or
`NEEDS_CONTEXT` and name exactly what remains.
