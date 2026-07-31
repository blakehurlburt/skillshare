---
name: ios-clean
version: 2.0.0
description: Remove DebugBridge and its /ios-qa wiring from an iOS app safely, reversibly, and completely. (gstack)
allowed-tools:
  - Bash
  - Read
  - Edit
  - Glob
  - Grep
  - AskUserQuestion
triggers:
  - clean the ios debug bridge
  - remove debugbridge
  - strip the gstack ios instrumentation
---
<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->


## When to invoke this skill

Use when asked to clean the iOS debug bridge, remove
DebugBridge, or strip gstack iOS instrumentation.

Voice triggers (speech-to-text aliases): "clean the iOS debug bridge", "remove DebugBridge", "strip the gstack iOS instrumentation".

# Remove DebugBridge from an iOS app

This is a cleanup convenience, not the release-safety mechanism. `/ios-qa`'s
structural guard remains the Debug-only SwiftPM dependency
(`.when(configuration: .debug)`) plus a CI Release build that rejects
DebugBridge symbols.

## Invariants

- Remove only artifacts whose content or project references prove they belong
  to DebugBridge: its package/products/targets and generated sources; app-side
  `#if DEBUG` imports and startup wiring; `@Snapshotable` attributes; generated
  `StateAccessor.swift` files; and, best-effort, the connected app container's
  `tmp/gstack-ios-qa.token`.
- Preserve business logic, property declarations, view/view-model code,
  unrelated Debug code, and other test or QA infrastructure. An ambiguous
  match is a finding, not permission to edit.
- Make the approved source and project-file changes recoverable before editing.
  Never discard pre-existing work, stage or commit changes, amend, force-push,
  or delete the SwiftPM cache.
- Do not report success unless source, project metadata, Release builds, and
  the built binary pass the applicable checks.

## Workflow

1. Establish the repository root, current Git state, app source roots, package
   manifests/Xcode projects, scheme, bundle identifier, and connected device or
   simulator. Do not edit yet.
2. Inventory bridge-owned candidates with surrounding context. Recognize the
   installed variants (`DebugBridge`, `DebugBridgeCore`, `DebugBridgeUI`,
   `DebugBridgeTouch`, `DebugBridgeManager`, `StateServer`, `DebugOverlay`,
   `DebugBridgeUIWiring`, `startGstackDebugBridge`, `@Snapshotable`, and
   generator-marked `StateAccessor.swift`), but classify ownership from
   structure and provenance rather than names alone.
3. Show the user the exact candidate files, relevant line counts, proposed
   action per item, ambiguities, device-token feasibility, and recovery plan.
   Ask once: **proceed**, **dry run**, or **abort**. Dry run ends after the
   inventory report. Reconfirm if later discovery materially expands scope.
4. On approval, read [references/removal-playbook.md](references/removal-playbook.md)
   and apply it to the discovered project shape. Back up every affected path,
   then make the smallest syntax-aware edits. Remove the on-device token only
   when the app container is reachable; otherwise record that limitation.
5. Read [references/verification.md](references/verification.md) and run every
   applicable check. A missing-symbol build failure means cleanup is incomplete:
   stop, preserve the evidence and backups, and report the remaining reference.
6. Report removed files/constructs, untouched ambiguous items, backup location,
   build and symbol-check results, and whether device-token cleanup succeeded.

## Completion standard

The app source and project metadata contain no bridge-owned reference or
`@Snapshotable` attribute, `swift build -c release` and the app's Release
`xcodebuild` succeed when applicable, and `nm -j` shows no DebugBridge symbol in
the actual built executable. Anything not run is an explicit verification gap,
not a pass.
