# Setup and bridge

Read this file for a cold session, a missing or stale DebugBridge, or a build that
does not match the connected app. Setup changes the app source and device. Obtain
approval unless the user's request already grants that scope.

## Resolve the target

Identify these from the repository and Xcode metadata before editing or installing:

- Source root and the project or workspace the app actually builds from
- App scheme, Debug configuration, bundle ID, signing team, and deployment target
- Connected device name, UDID, pairing state, and lock state
- Existing DebugBridge wiring, generated accessors, and project-specific build flow

Prefer structured Xcode and `devicectl` output over names inferred from paths. If
more than one device, scheme, or app target is plausible, ask the user. Never pair,
trust, unlock, change signing, or choose a personal device on the user's behalf.

The host needs macOS, Xcode command-line tools, Swift 5.9 or newer, and a connected,
paired iPhone. Tailnet prerequisites are separate; read
[tailnet access](tailscale-acl-example.md) only when remote control is requested.

## Generate the state interface

Inspect the app's `@Observable` types and the fields explicitly exposed through
`@Snapshotable`. Do not expose unrelated state for convenience.

Use the bundled generator's interface in `../scripts/gen-accessors.ts` or the Swift
package under `../scripts/gen-accessors-tool/`. Discover its current arguments from
the source or help output. Direct generated output to the intended app target and
review the diff before building. The accessor hash is the snapshot schema identity;
changing it invalidates cached snapshots and warm sessions.

## Install the debug-only bridge

Treat `../templates/` as the canonical implementation assets:

- `Package.swift.template` defines the Core, Touch, and UI products.
- `StateServer.swift.template` defines authenticated state and interaction routes.
- `Bridges.swift.template` and the touch templates implement screenshots,
  accessibility, and input.
- `DebugBridgeWiring.swift.template`, `DebugBridgeManager.swift.template`, and
  `DebugOverlay.swift.template` provide lifecycle and visible attribution.
- `StateAccessor.swift.template` is filled by code generation.

Adapt these assets to the app's existing project structure and style. Keep every
bridge import, target dependency, server start, accessor registration, and overlay
behind Debug configuration gates. Do not weaken release guards to make setup easier.
Before installation, inspect the staged or working diff so no unrelated target,
entitlement, URL scheme, or production networking changed.

## Build, install, and launch with evidence

Use the repository's build command when it is trustworthy. Otherwise resolve the
scheme and destination through Xcode, build a signed Debug `.app` for the selected
UDID, and install that exact bundle with `devicectl`. Do not infer installation from
a successful compile.

Retain concise evidence for the session frame:

1. Build command and successful exit status
2. Resolved scheme, configuration, destination UDID, bundle ID, and `.app` path
3. Successful `devicectl` installation and launch for that bundle
4. `/healthz` response from the running app with expected build ID and accessor hash

If the build succeeds but identity cannot be confirmed on-device, setup is not
complete. Diagnose signing, target selection, stale DerivedData, or installation
before testing product behavior.

## Bootstrap the local daemon

The daemon sources in `../daemon/src/` define the current interface. In particular,
`tunnel-bootstrap.ts` selects the authorized device, launches the app, resolves the
CoreDevice IPv6 address, reads the short-lived boot credential from the app
container, and rotates it to an in-memory token. `devicectl.ts` contains the device
discovery, tunnel resolution, launch, copy, and install adapters.

Pass the resolved UDID and bundle ID through the daemon's supported environment or
arguments. Bind the control listener to loopback by default. Do not print, persist,
paste, or report either boot or rotated tokens. Confirm the old boot token has been
rotated before beginning QA.

## Validate a warm session

`~/.gstack/ios-qa-session.json` is a hint, not authority. Reuse it only when all of
these are true now:

- The cached UDID is the authorized, connected, paired device.
- The daemon health endpoint responds on loopback.
- The app health response matches the installed build ID and accessor hash.
- The CoreDevice tunnel responds and the app is the expected bundle.
- The requested mode and capability do not exceed current authorization.

Invalidate the cache on mismatch, explicit cold start, disconnect, reinstall,
schema change, or uncertain identity. Then rebuild or bootstrap only the layer that
is stale.
