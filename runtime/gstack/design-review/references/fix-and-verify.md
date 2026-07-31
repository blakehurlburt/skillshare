# Fix and verification protocol

Read this only after fixes are authorized.

## Select and locate

Work from the highest-impact fixable finding. Use its screenshot, page state, and
acceptance condition to locate the responsible source. Read surrounding components,
styles, tokens, and existing tests before editing. The rendered audit remains the
truth; source inspection explains how to change it.

Keep each change within the approved finding. Prefer the smallest coherent remedy, but
do not force a CSS patch when semantics, DOM structure, or interaction behavior is the
root cause. Match surrounding naming, idiom, component boundaries, and design tokens.

For an ambiguous layout, hierarchy, or composition change, a target mockup can make
the acceptance condition concrete. Save it with the audit artifacts, show it to the
user, and obtain approval when it materially chooses a new visual direction. Skip
mockups for obvious token or state corrections.

## Protect scope and user work

Inspect the working tree before the first edit and before each commit. Stage only files
belonging to the current finding. Never include, rewrite, stash, or discard pre-existing
user changes. If an overlap cannot be separated safely, stop and ask.

One commit should represent one coherent finding and use the finding ID in a clear
design-focused message. If the repository or user forbids commits, preserve the same
logical separation without committing.

## Verify each fix

Return to the exact page and state that produced the finding, then prove the acceptance
condition. Capture and inspect an after screenshot paired with the before evidence.
Also check the nearest affected states:

- the relevant mobile, tablet, desktop, and wide compositions
- keyboard order and focus visibility for changed controls
- accessible name, semantics, target size, and contrast where affected
- hover, pressed, disabled, loading, empty, success, and error states touched by the
  change
- console/network errors and visible layout shifts
- reduced motion or theme variants when the change crosses those systems

Use judgment about blast radius. A token change may require cross-page sampling; a
local copy fix may not. Never classify a fix as verified solely because the build
passes or the source looks correct.

If JavaScript behavior changed, add a focused regression test that reproduces the old
failure and matches existing project test conventions. Run the narrow test and the
relevant suite. CSS-only changes normally rely on rendered before/after verification;
do not bootstrap an unrelated test framework or CI system during design review.

Classify the result:

- **verified:** observed acceptance condition passes and no relevant regression appears
- **best-effort:** fix is applied but a named state could not be reached or measured
- **reverted:** the remedy caused a regression and the skill's own change was safely
  undone
- **deferred:** no safe in-scope remedy exists yet

If a regression appears, stop expanding the patch. Undo only this skill's own isolated
change, preserve evidence, and either try a materially different remedy or ask the user
when the correct tradeoff is ambiguous. Do not loop through cosmetic variants.

## Reassess during the loop

Pause when the work stops being a sequence of local design fixes and becomes a redesign,
design-system migration, or broad component rewrite. Also pause after a revert, when
multiple routes regress, or when source changes begin touching unrelated domains. Show
what is verified, what changed, and the available choices. Arbitrary fix counts are not
a substitute for blast-radius judgment.

## Final pass

After the last fix:

1. Re-run the affected portion of the audit from a fresh browser state.
2. Compare all target mockups with after screenshots when mockups were approved.
3. Recompute grades from observed results and flag any category that worsened.
4. Update finding statuses, files, commits, and before/after evidence.
5. Write the report and compatible regression baseline.

A clean final report distinguishes what was seen, what was measured, and what remains
an inference. Use DONE_WITH_CONCERNS whenever a material acceptance condition remains
unverified.
