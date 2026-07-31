# Verification and recovery

Read this file before repairing a finding, after a repair, or when device plumbing
may be masquerading as an app defect.

## Make findings reproducible

For each material finding, preserve only the evidence needed to establish:

- Expected user-visible behavior and the source of that expectation
- Starting state and reset strategy
- Exact actions and the first state transition that diverged
- Device, OS, bundle/build ID, accessor hash, and test mode
- Before/after screenshots, relevant accessibility output, and relevant state
- Reproduction consistency, user impact, and confidence in the suspected layer

Redact personal content, tokens, full device identifiers, and irrelevant state.
When evidence is timing-sensitive, record the condition and duration rather than
claiming a deterministic bug from one delayed frame.

## Repair gate and scope

If the request did not authorize fixes, report the finding and a proposed repair.
Do not edit source. Harness installation approval is not repair approval.

When fixes are authorized:

1. Reproduce from a known baseline before editing.
2. Identify whether the defect belongs to product code, accessibility, debug bridge,
   test data, device permissions, signing/install state, or the QA harness.
3. Change the smallest coherent source scope that fixes the cause. Preserve unrelated
   work and match the surrounding code.
4. Ask before broad refactors, persistent data migrations, entitlement changes,
   backend mutations, or any scope beyond the authorized finding.

## Verify the repair

A passing build is necessary but not sufficient. Verify in this order:

1. Build the intended Debug target and retain successful build evidence.
2. Install and launch that exact bundle on the authorized device.
3. Confirm `/healthz` reports the new build and expected accessor hash.
4. Reset to a known baseline without bypassing the behavior under test.
5. Re-run the exact reproduction and verify the visible outcome with a fresh
   screenshot and accessibility tree.
6. Check relevant state invariants and side effects.
7. Exercise adjacent transitions most likely to share the repaired code path.
8. Confirm DebugBridge remains absent from Release linkage when bridge wiring changed.

Choose adjacent regression coverage from the actual fix and product context. Useful
dimensions include the reverse transition, empty/error/retry states, interrupted
navigation, permissions, lifecycle, network changes, accessibility text size,
orientation, or appearance, but only when they can plausibly affect this behavior.
Do not turn the list into mandatory ceremony for every app.

If the old failure no longer reproduces before the repaired build is installed,
report an inconclusive result and investigate baseline drift. Do not credit the fix.

## Diagnose the layer before retrying

| Evidence | Likely layer | Next check |
|---|---|---|
| Daemon health fails | Host process or port | Process ownership, loopback bind, and stale PID/session metadata |
| Device is absent or unpaired | CoreDevice/user state | Cable, trust, pairing, lock state, and selected UDID |
| App health fails but device responds | Build, launch, or bridge | Installed bundle, running process, Debug wiring, and tunnel address |
| Build/accessor identity differs | Stale install or schema | Rebuild, reinstall, relaunch, and invalidate cached snapshots |
| Screenshot and elements disagree | Rendering/accessibility/timing | Overlay, window selection, frames, animation, and a fresh observation |
| Action returns success but UI does not change | Wrong target or product logic | Element semantics, coordinates, enabled state, state transition, and logs |
| Restore returns schema mismatch | Incompatible snapshot | Discard it and capture a new baseline; never coerce the schema |
| Tailnet identity or capability fails | Remote authorization | WhoIs identity, allowlist expiry, requested tier, token TTL, and audit attempts |

Retry only after the evidence points to a changed condition. After three failures in
the same layer, stop, summarize what was tried, and ask for the missing device/user
action or engineering decision.

## Cleanup and handoff

At the end of any run:

- Release the active device session and revoke remote session tokens.
- Stop tailnet listening unless the user explicitly wants it left available.
- Stop orphaned daemon or keepalive processes without disrupting another live owner.
- Remove ephemeral tokens and unnecessary screenshots/recordings; keep redacted bug
  evidence only as long as the user needs it.
- Restore test state only with a compatible snapshot and the user's approval.
- Describe any DebugBridge source changes still present. Invoke `/ios-clean` only
  when removal is requested.

Hand off the exact build tested, coverage completed, unresolved findings, cleanup
state, and any action that still requires the user's device or account.
