---
name: ios-sync
preamble-tier: 3
version: 1.1.0
description: Reconcile an installed iOS debug bridge with one authoritative local gstack source while preserving app-specific edits and leaving the app buildable, testable, and recoverable. (gstack)
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Glob
  - Grep
  - AskUserQuestion
triggers:
  - resync the ios debug bridge
  - regenerate ios accessors
  - update the gstack ios instrumentation
---
<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->


## When to invoke this skill

Reconciles template-backed bridge artifacts and typed @Observable state
accessors. Use after you upgrade gstack or add @Observable models and
@Snapshotable properties that need accessor coverage.
Use when asked to "resync the iOS debug bridge", "regenerate iOS
accessors", or "update the gstack iOS instrumentation".

Voice triggers (speech-to-text aliases): "resync the iOS debug bridge", "regenerate iOS accessors", "update the gstack iOS instrumentation".

## Shared preamble

Set `SKILL_NAME=ios-sync`, then read and follow
[the shared gstack preamble](../../_shared/preamble.md). Read it once per session;
run its per-skill start and end actions for this invocation.

# Sync the iOS debug bridge

Reconcile only the app's installed debug-bridge artifacts with one local,
authoritative gstack source. The result should retain intentional app edits,
contain freshly generated accessors, pass the builds that exercise it, and have
an exact recovery path.

## Sync contract

1. **Establish ground truth.** Locate the app repository, source roots,
   `DebugBridgeGenerated`, build scheme or package, and the complete upstream
   `ios-qa` source. Prefer the current gstack worktree only when the user is
   developing gstack there; otherwise use the installed source adjacent to this
   skill. Never fetch templates over HTTP or mix templates and generator code
   from different roots.
2. **Inspect before deciding.** Read repository status, installed provenance and
   version evidence, upstream provenance, template-backed files, generated
   accessors, and the relevant `@Observable` / `@Snapshotable` declarations. If
   there is no semantic or source-version delta, report the evidence and stop.
3. **Preview and ask.** Before any app write, show the exact target files, what
   will be regenerated or merged, which local edits will survive, how the result
   will be verified, and where recovery material will live. Obtain explicit user
   approval for that write set. A general request to sync authorizes inspection,
   not an unseen overwrite.
4. **Preserve, then reconcile.** Back up every existing target with a manifest,
   touch no unrelated dirty file, generate accessors through the selected
   upstream generator interface, and merge template-backed files without
   flattening app-specific behavior. `GSTACK-EDIT-LINE` is an explicit preserve
   signal, not the only way a file can be customized. Do not hand-edit
   generator-owned accessor output.
5. **Verify the result.** Check generated-file integrity and the final diff, run
   the Swift package and Xcode builds that exercise the bridge, then perform the
   device/daemon/token/snapshot checks when that environment is available. A
   skipped check is an explicit handoff concern, never a pass.
6. **Hand off evidence.** Report the upstream root and revision/version evidence,
   changed files, preserved edits, backup location, build and live results, and
   any remaining uncertainty.

Use judgment when the app layout or installed version differs from the common
case. The contract is the outcome; the detailed procedure is loaded only when
needed:

- Read [discovery and reconciliation](references/discovery-and-sync.md) before
  proposing or applying a sync.
- Read [verification and recovery](references/verification-and-recovery.md)
  after files change or when diagnosing a failed sync.

## Stop conditions

- If no single complete upstream source can be identified, stop before mutation.
- If an intended target overlaps unexplained pre-existing work, surface the
  collision and ask rather than overwriting, stashing, or resetting it.
- If the selected generator's real interface contradicts this guide, follow the
  source interface and report the documentation drift.
- If approval is declined or unavailable, leave the app unchanged and report the
  proposed write set.
