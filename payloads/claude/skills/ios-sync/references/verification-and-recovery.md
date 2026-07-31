# Verification and recovery

Read this after reconciliation or when a previous sync failed. Verification is
layered so unavailable hardware does not hide what was and was not proved.

## Generated-file integrity

Inspect every changed artifact and the final scoped diff. Check that:

- no raw template placeholder, conflict marker, or `.template` filename leaked
  into compiled output;
- generated headers remain truthful and generator-owned code was not manually
  patched;
- declarations, bridge registration, package wiring, and accessors are not
  duplicated;
- each intended `@Snapshotable` field appears in the generated accessor schema,
  while unmarked fields, fixtures, tests, and generated sources do not;
- the generator's reported hash or cache evidence agrees with the emitted file
  and changed source set;
- installed version metadata matches the selected upstream source only after a
  successful reconciliation;
- post-sync hashes and changed paths are captured for the handoff.

If the selected upstream is itself under development, run its scoped generator
tests or build before treating newly changed generator/template inputs as sound.

## Compile and test the app

Run `swift build` against the package that owns or consumes the generated bridge
when the app exposes that build surface. Run the relevant `xcodebuild` scheme and
destination in Debug, since that is where the bridge links. If package wiring or
debug-only boundaries changed, also exercise the closest Release build that
proves the bridge does not leak into production configuration.

Use the project's existing test commands and flags rather than assuming a canned
command. Capture the exact command, exit status, and concise failure evidence. Do
not proceed to live-device verification after a compile failure.

## Verify the live bridge

When the paired device and daemon are available:

1. Reinstall or relaunch the newly built app.
2. Confirm the daemon reconnects and rotates the boot token; never print the
   credential in the transcript or report.
3. Query `GET /state/snapshot` through the normal authenticated path.
4. Confirm the returned accessor/schema hash and keys reflect the regenerated
   output, including any newly added or moved `@Snapshotable` field.

If hardware, signing, or the daemon is unavailable, report code verification as
complete with the live layer explicitly unverified.

## Failure handling

On generator, merge, or compile failure, stop further mutation and preserve the
error plus the failed scoped diff. Diagnose whether the fault comes from the
upstream input, code generation, a carried-forward app customization, or an
unrelated pre-existing issue.

Offer to restore only the approved targets from the verified backup. Ask before
restoring unless the approval brief explicitly authorized automatic rollback.
After restoration, compare hashes with the manifest. Never use repository-wide
`git restore`, stash, reset, or checkout as a shortcut.

If a new observable type does not change the schema, first check whether the
desired field is actually marked `@Snapshotable` and whether its source was
inside the generator input boundary. Exclusion may be correct. Adding or moving
the wrapper is an app behavior change and needs separate approval.

If tests or fixtures appear in accessor output, do not assume an `--exclude`
flag exists. Reinspect the selected generator's interface and narrow the source
boundary; if that cannot be done without restructuring or a temporary filtered
input, ask before expanding scope.

## Handoff

Use the skill completion status and report:

- upstream source root and revision/version evidence;
- changed, added, removed, and deliberately untouched files;
- app customizations retained and any merge judgment applied;
- backup manifest location and whether recovery was tested;
- generator integrity, Swift build, Xcode build, tests, and live bridge results;
- every skipped check or unresolved concern.
