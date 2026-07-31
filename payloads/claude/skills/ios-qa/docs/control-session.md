# Control session

Read this file when choosing capabilities, interpreting observations, issuing
actions, or resuming a run after state may have changed.

## Use the protocol as an interface

The code is the high-fidelity contract:

- `../daemon/src/types.ts` maps routes to minimum tailnet capability tiers.
- `../daemon/src/proxy.ts` defines forwarding and route classification.
- `../templates/StateServer.swift.template` defines app-side auth, sessions,
  snapshots, and action payloads.
- `../templates/Bridges.swift.template` defines screenshot, accessibility, and
  interaction behavior.

Read the relevant source before depending on an exact payload or error. Do not copy
old command examples when the interface can answer the question directly.

## Observation frame

A usable observation binds all evidence to one moment and app identity:

- Timestamp, device UDID, bundle/build ID, and accessor hash
- Screenshot dimensions and visible UI
- Accessibility roles, labels, values, enabled state, frames, and identifiers
- Only the relevant approved snapshot fields
- Previous action, expected transition, and whether the UI is still settling

Screenshot is user-visible truth; accessibility is semantic and interaction truth;
state explains internal conditions. None is sufficient alone. If they disagree,
investigate rendering, accessibility, timing, overlays, or stale state before acting.

After every action, app foreground/background change, permission prompt, build
install, network transition, or meaningful delay, mark the prior observation stale.
Poll for a stable, relevant condition rather than relying on a fixed sleep when the
interface exposes a better signal.

## Capabilities

Choose the narrowest tier for the next action, not the broadest tier for the run.

| Tier | Intended surface |
|---|---|
| `observe` | Health, screenshot, accessibility, and state reads |
| `interact` | Observe plus session locking and visible tap/swipe/type actions |
| `mutate` | Interact plus writes to approved snapshotable state |
| `restore` | Mutate plus atomic restore of a compatible snapshot |

Local loopback is the trust boundary for the spawning agent, but the same
least-capability discipline still applies to behavior. Remote sessions are enforced
by the daemon and must be identity-scoped, time-limited, and revoked after use.

## State-action loop

1. Start from a fresh observation and a testable product hypothesis.
2. Select one action whose result will advance the user flow or distinguish likely
   causes.
3. For interaction, acquire the device session and include its current session ID.
4. Execute one coherent action. Avoid speculative action chains based on an old
   screenshot.
5. Observe the resulting state and compare it with the expected user-visible result.
6. Release the session promptly, record the result, and choose the next action.

Keep the lock alive only during active interaction. On failure or interruption,
release it when possible; otherwise let the server's orphan timeout expire before
another controller acts. A lock conflict is session state to resolve, not a reason
to bypass locking.

## UI actions and state mutation

Prefer taps, swipes, and typing when the transition itself is under test. Use
accessibility semantics to select targets and screenshots to verify placement and
rendering. Coordinate taps are a fallback when the element surface cannot express
the intended target; re-observe immediately because geometry can shift.

Use a state write only to establish relevant test prerequisites that would be
impractical through UI. Before writing, capture the current value, confirm the key
is `@Snapshotable`, and scope the change to the current test. Never use internal
state to skip the behavior being evaluated or to conceal a visible failure.

Restore only a snapshot from the same accessor hash and compatible build, and only
with user authorization when it changes persistent app data. Validate the entire
snapshot before applying it atomically.

## Demo and recording

In demo mode, drive every product transition through visible UI. Do not use state
writes or restores to skip steps. Enable the bundled attribution overlay, and use
recording mode only with the user's consent. Keep the frame rate high enough to
show actions without retaining more private footage than needed.

## Consequential controls

Treat a visible control as consequential when it can spend money, contact another
person, publish, delete remote data, change an account, grant a permission, or
accept terms. Test navigation and validation up to the final boundary, then stop.
Continue only when the user explicitly authorizes the exact live action. Device or
session authorization does not imply authorization for the app's external effects.
