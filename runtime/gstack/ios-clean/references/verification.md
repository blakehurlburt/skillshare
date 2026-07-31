# DebugBridge cleanup verification

Run all checks that apply to the discovered project. Record commands, outcomes,
and any unavailable prerequisite. A skipped check is a gap, not success.

## Residual scan

Search app source and project metadata—not caches, build products, or the
backup—for bridge identifiers and `@Snapshotable`. The clean result has:

- no `DebugBridge`, `DebugBridgeCore`, `DebugBridgeUI`, or `DebugBridgeTouch`
  import, target, product, package, or symbol reference;
- no `DebugBridgeManager`, bridge-only `StateServer` startup,
  `DebugBridgeUIWiring`, `DebugOverlay`, or `startGstackDebugBridge` wiring;
- no `@Snapshotable` attribute;
- no generator-owned `StateAccessor.swift` or copied bridge source left in an
  active target.

Inspect every residual match. Do not suppress it merely to make the scan pass;
classify it as an incomplete removal or a documented, user-approved exception.

## Project and build checks

1. Confirm the diff contains only approved cleanup and project files still
   parse (`swift package dump-package` where relevant, plus `xcodebuild -list`
   for the selected project/workspace).
2. Run `swift build -c release` for each affected Swift package.
3. For the app scheme, run the existing Release build/install path against the
   discovered device when available:

   ```sh
   xcodebuild -scheme <SchemeName> -destination 'platform=iOS,id=<UDID>' -configuration Release build install
   ```

   If a connected device is not available, use the project's valid Release
   build destination and report that install/device verification was skipped.
4. If a build fails because any DebugBridge module or symbol is missing, stop:
   the removal is incomplete. Preserve the failure output and locate the
   remaining consumer before making any further edit.

## Binary check

Resolve the actual executable from the Release build settings/output rather
than guessing a path. Run `nm -j` on it and require no symbol containing
`DebugBridge` (including Core/UI/Touch variants). If the binary is stripped or
`nm` cannot inspect it, report the symbol check as unavailable and retain the
successful Release-link result separately.

## Recovery and cleanup result

Confirm the backup directory remains readable. Report:

- edited and deleted paths plus counts;
- residual-scan result and any approved exception;
- SwiftPM, Xcode Release, install, and `nm` outcomes separately;
- whether `tmp/gstack-ios-qa.token` was removed or could not be verified;
- the backup location and exact verification gaps.

Do not remove the backup automatically; let the user decide when the cleanup is
accepted.
