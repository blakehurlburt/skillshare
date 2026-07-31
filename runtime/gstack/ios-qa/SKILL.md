---
name: ios-qa
preamble-tier: 1
version: 1.1.0
description: |
  Run state-aware QA on a real iPhone for SwiftUI apps: inspect the current UI,
  accessibility tree, and approved debug state; exercise relevant flows; report
  reproducible bugs; and, when authorized, repair and verify them on-device.
  Use for live-device iOS testing, iPhone app QA, device-only bug reproduction,
  remote tailnet QA, or a visible agent-driven demo. (gstack)
voice-triggers:
  - "iOS quality check"
  - "test the iPhone app"
  - "run iOS QA"
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Grep
  - Glob
  - AskUserQuestion
triggers:
  - ios qa
  - test the iphone app
  - test my ios app
  - find bugs on the device
  - qa the ios app
---

# Live-device iOS QA

Drive a real iPhone through the app's debug-only bridge. Treat each action as a
state transition: observe fresh device state, choose the smallest useful action,
then verify what the user can see.

If available, read `../../_shared/preamble.md` once per session and run its
per-skill block with `SKILL_NAME=ios-qa`.

## Keep a session frame

Track these facts as the run evolves. Do not assume cached values are current.

- Goal and current coverage hypothesis
- Mode: local USB, tailnet, or demo
- Repair authority: report-only or user-authorized fixes
- Source root, scheme, bundle ID, device UDID, build ID, and accessor hash
- Current capability, baseline/reset strategy, and last fresh observation
- Findings, attempted repairs, verification evidence, and cleanup still owed

After compaction or interruption, reconstruct this frame from the device, build
output, session cache, and notes before acting.

## Boundaries

- Use only a device and app the user authorized for this run. Let the user pair,
  trust, unlock, sign in, or approve system permission prompts when required.
- Default to local USB and the least capability that can complete the next step.
  Enable tailnet access or disclose device output remotely only with explicit
  user authorization.
- Never complete a purchase, transfer money, send a real message or notification,
  publish content, accept legal terms, or make another consequential external
  action unless the user explicitly authorizes that exact action. Prefer test
  accounts and stop before the final irreversible control.
- Treat screenshots, accessibility text, app state, tokens, device identifiers,
  and audit logs as private. Keep them local, redact reports, and never commit
  credentials or raw personal data.
- QA is report-only unless the user has authorized source repairs. Harness setup
  also changes the app and needs approval unless already authorized by the request.
- Limit state writes to relevant `@Snapshotable` debug state. Do not mutate app
  data or source merely to manufacture a passing result.

## Workflow

### 1. Frame the run

Resolve the target app, device, goal, mode, and repair boundary. Read enough source
to understand the product's states and likely risks. Build a contextual coverage
hypothesis from the user's goal, current UI, recent changes, and important state
transitions. Use judgment instead of expanding a generic screen checklist.

If the bridge is absent, the build identity changed, or the warm session is stale,
read [setup and bridge](docs/setup-and-bridge.md) before proceeding.

### 2. Establish fresh evidence

Confirm the intended device is connected and paired, the intended Debug build was
built and installed, the app launched, and `/healthz` reports the expected build
and accessor hash. A daemon process or cache file alone is not evidence of a live
session.

Capture a fresh observation tuple:

1. Screenshot for user-visible truth
2. Accessibility elements for semantics, values, and actionable targets
3. Approved state snapshot for internal context

Reconcile disagreements rather than trusting one channel. Read
[control sessions](docs/control-session.md) when creating a session, choosing a
capability, or using state access.

### 3. Exercise the app

Repeat until the goal is covered or evidence stops improving:

1. Choose one action that distinguishes a product hypothesis or advances a real
   user flow.
2. Acquire the device session only when an interaction is imminent.
3. Tap, swipe, or type through visible UI when that tests the user experience.
   Use state mutation only for relevant setup that UI traversal cannot reasonably
   provide, and never in demo mode.
4. Wait for the resulting transition, then reacquire screenshot, elements, and
   relevant state. Treat the prior observation as stale.
5. Release the session promptly and update the session frame.

When behavior looks wrong, reproduce it from a known baseline and retain the
smallest evidence set that proves the user-visible failure. Distinguish an app bug
from stale state, bridge failure, test-data problems, permissions, or device state.

### 4. Repair only within authority

For report-only runs, stop at a reproducible finding and proposed fix. If repairs
are authorized, change the smallest coherent source scope, preserve unrelated user
work, and keep DebugBridge code out of Release builds. Ask before expanding beyond
the approved repair or changing persistent/remote data.

Read [verification and recovery](docs/verification-and-recovery.md) before editing
or when the device, bridge, build, or tunnel fails.

### 5. Verify on the current build

Rebuild, reinstall, relaunch, and confirm the new build identity on the same
authorized device. Re-run the exact failing path from a known baseline, then test
the adjacent states most likely to regress. Verify with fresh screenshots and
accessibility output, not state alone. Do not claim a fix from source inspection or
a successful build.

### 6. Clean up and hand off

Release the device session. Revoke remote tokens and stop tailnet exposure when no
longer needed. Stop orphaned daemon/tunnel processes, remove ephemeral sensitive
artifacts, and restore test state only when its schema matches and the user approved
the restore. Use `/ios-clean` only when the user wants the DebugBridge removed.

Report the mode, device/build identity, coverage exercised, findings, repairs,
verification evidence, cleanup performed, and any remaining risk or manual step.

## Load details only when needed

- [Setup and bridge](docs/setup-and-bridge.md): cold start, code generation,
  debug-only wiring, build/install/launch evidence, and warm-session validation.
- [Control session](docs/control-session.md): observation/action interfaces,
  capability selection, state freshness, demo behavior, and privacy boundaries.
- [Tailnet access](docs/tailscale-acl-example.md): remote authorization,
  identity allowlists, token lifecycle, network exposure, auditing, and revocation.
- [Verification and recovery](docs/verification-and-recovery.md): finding evidence,
  repair approval, contextual regression coverage, failure diagnosis, and handoff.

The bundled daemon and Swift templates are the canonical protocol references. Read
their source when a parameter or endpoint contract matters instead of copying a
canned command from this guide.
