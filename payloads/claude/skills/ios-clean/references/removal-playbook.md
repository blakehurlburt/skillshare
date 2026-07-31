# DebugBridge removal playbook

Load this only after the user approves the inventory. Adapt to the repository's
actual SwiftPM/Xcode layout; these are ownership and safety rules, not a demand
to force every project through identical commands.

## Protect the current state

Before mutation, record `git status --short` and the relevant diff. Create a
uniquely named temporary backup directory and copy every file or directory that
will be edited or deleted, preserving enough relative path information to put
it back. Include untracked and already-modified paths. Report the backup path
and do not treat `git restore` as safe when it would erase pre-existing work.

Do not stage, commit, clean, reset, or rewrite history. Do not delete package
caches or derived data. If a candidate cannot be backed up or its ownership is
unclear, leave it untouched and report it.

## Remove only proven bridge artifacts

### Swift app wiring

- Remove bridge imports and calls only when their enclosing structure proves
  they are app-side bridge wiring. Installed forms include
  `import DebugBridge*`, `DebugBridgeManager.shared.start(...)`,
  `startGstackDebugBridge(...)`, `StateServer.shared.start()`, and
  `DebugBridgeUIWiring.installAll()`, including any bridge-owned
  `DebugOverlay` installation.
- Delete an entire `#if DEBUG` block only when it contains bridge wiring,
  comments, and whitespace exclusively. In a mixed block, remove only the
  bridge statements/imports and preserve the condition and unrelated Debug
  code. Keep surrounding lifecycle code intact.
- Remove the `@Snapshotable` attribute token from canonical state properties;
  preserve each declaration, its other attributes, comments, initial value,
  access control, and order.

### Generated sources

Delete `StateAccessor.swift` only when both its content and provenance identify
it as generated bridge output. Recognized markers include:

- `// AUTO-GENERATED — DO NOT EDIT. Regenerate with /ios-sync.`
- `// AUTO-GENERATED from gstack/ios-qa/templates/StateAccessor.swift.template`
- the legacy `// Auto-generated state accessor` header

A filename alone is insufficient. Likewise, remove copied DebugBridge source
directories or files only when generated markers, module structure, and
project references establish that they are bridge-owned. Put every deletion in
the approval inventory and backup first.

### SwiftPM and Xcode metadata

- In `Package.swift`, remove the DebugBridge package dependency, bridge library
  products/targets, and only the consuming-target dependencies that resolve to
  those products. Preserve commas, array structure, conditional dependencies,
  and all unrelated settings. Handle `DebugBridge`, `DebugBridgeCore`,
  `DebugBridgeUI`, and `DebugBridgeTouch` variants.
- A standalone copied DebugBridge manifest may define the bridge package rather
  than consume it. Remove the approved bridge-owned package directory as a
  unit only after backing it up; do not leave a syntactically empty manifest.
- If an `.xcodeproj/project.pbxproj` contains the SPM attachment, mutate only
  complete bridge-owned package/product objects and their references. Never
  delete an object because one display name matched. Let SwiftPM/Xcode refresh
  `Package.resolved` after the dependency graph is valid rather than hand-
  deleting unrelated pins.
- After project-file edits, inspect the diff for balanced syntax and ensure
  `xcodebuild -list` can still parse the project/workspace before continuing.

## Device boot token

The token lives at `tmp/gstack-ios-qa.token` inside the app data container
(`NSTemporaryDirectory()` in the app). After source cleanup, remove it
best-effort using the available simulator or `devicectl` app-container access
for the discovered UDID and bundle identifier. Do not copy or print the token.
If the device is disconnected, locked, the app is absent, or the host tooling
cannot delete container files, report token cleanup as not verified; do not
broaden cleanup to unrelated app-container data.

## Self-review before verification

Compare the working tree with the pre-removal state. Every changed hunk must
map to an approved bridge artifact, property declarations must remain valid,
unrelated Debug blocks must be unchanged, and the backup must still exist.
