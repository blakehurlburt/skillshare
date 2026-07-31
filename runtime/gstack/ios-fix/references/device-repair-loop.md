# Device repair loop

Read this reference when operating the device bridge, changing source, building,
deploying, recovering from a failed attempt, or assembling the final evidence.
Use the active `/ios-qa` session and the repository's working commands; do not
repeat DebugBridge setup unless the session is absent or invalid.

## 1. Preserve the starting point

Before editing:

- Record the current branch, changed and untracked paths, and the diff for every
  file the repair may touch.
- Treat all pre-existing changes as user-owned. If the repair overlaps them,
  save a recoverable copy or patch outside the repository and record its path.
- Identify the files owned by this attempt. Recovery must remove only those
  hunks or files; never reset, clean, or overwrite the user's worktree wholesale.
- Keep credentials out of fixtures, screenshots, logs, and patches.

## 2. Capture a reproducible fixture

Acquire the device session before mutating state and release it when the
interaction is complete. Use the bridge by capability:

| Need | Bridge capability |
|---|---|
| Observe the UI | `GET /screenshot`, `GET /elements` |
| Capture restorable state | `GET /state/snapshot` |
| Reproduce through the UI | `POST /tap`, `/swipe`, `/type` |
| Set snapshot-eligible state | `POST /state/<key>` |
| Replay the fixture | `POST /state/restore` |

Prefer the route that matches the reported user experience. State writes are
acceptable for setup, but they must not bypass the behavior being tested.

Save:

- `<bug-slug>-pre.json`: the snapshot from the failing state.
- `<bug-slug>-pre.png`: the corresponding screen.
- A concise oracle naming the observed failure and expected outcome.
- The accessibility element, model field, log event, or other machine-checkable
  signal that distinguishes failure from success.

If the snapshot omits state essential to the bug, extend the existing snapshot
surface only when that is itself a safe, scoped part of the repair. Otherwise
stop and explain why the fixture is not faithful.

## 3. Confirm the root cause

Trace evidence across the actual path: input or restored state, model mutation,
derived state, view rendering, and device output. Check relevant recent changes
when the behavior regressed.

State one testable hypothesis at a time and run the cheapest discriminating
experiment. Temporary logging or assertions are useful when they establish the
cause; remove them before handoff unless they are valuable permanent diagnostics.

Ask the user only when the evidence exposes a choice they own, such as two valid
product behaviors or approval for a destructive migration. Competing technical
hypotheses are investigation work: test them.

## 4. Repair and recover

Make the smallest change that eliminates the confirmed cause. After each attempt:

1. Inspect the diff for unrelated edits and accidental generated changes.
2. Build before deploying.
3. If the build fails, diagnose the compiler evidence. Remove only the failed
   attempt before trying a different fix; do not roll back the baseline worktree.
4. Keep at most one unverified fix hypothesis active at a time.

If the repair expands into a dependency change, persistent-data migration,
security/capability change, or multi-module redesign, pause and obtain the
approval appropriate to that new scope.

## 5. Build, install, launch, reconnect

Discover the workspace or project, scheme, configuration, bundle identifier,
and connected-device UDID from the repository and the active `/ios-qa` session.
Reuse a command already proven in this project when one exists.

Treat these as separate results:

1. The app compiles for the intended physical-device destination.
2. The new app bundle is installed on that device.
3. The intended bundle is launched.
4. The daemon reports healthy and reconnects to the new StateServer instance.
5. Authentication rotates to the new in-memory session token.

Do not print or persist the boot or session token. If a wrapper owns these
steps, use its expressive parameters rather than reconstructing shell commands.

## 6. Verify from fresh evidence

Restore `<bug-slug>-pre.json`, repeat the same interaction, and evaluate the
saved oracle. Inspect the signals relevant to the bug: restored state,
accessibility tree, screen, logs, and visible interaction. Capture a post-fix
screenshot when it materially shows the result.

Then verify both layers:

- The regression test fails against the unfixed behavior and passes with the
  repair, or an equivalent controlled check proves the same distinction.
- The relevant project build and tests pass without a new warning or failure
  attributable to the patch.

For the periodic real-device test, load the pre-fix snapshot, restore it through
the bridge, exercise the failing behavior, and assert the oracle. Gate it with
`GSTACK_HAS_IOS_DEVICE=1` so normal test runs do not pretend hardware exists.

## 7. Failure handling

| Evidence | Response |
|---|---|
| `409 schema_mismatch` on restore | Regenerate state accessors, establish an equivalent failing state, and capture a fixture for the new schema. Do not reuse a stale snapshot. |
| Device disconnects | Preserve the current attempt, reconnect, wait for daemon health, then restart verification from snapshot restore. |
| Build succeeds but behavior is unchanged | Treat the attempt as disproven; first confirm the new bundle was installed and launched, then remove only that attempt and revise the hypothesis. |
| Build fails | Use compiler output to diagnose; keep baseline user changes and remove only this attempt if a different repair is needed. |
| Three hypotheses or attempts fail | Stop with the evidence table and best remaining explanation. Do not add a fourth speculative patch. |
| Fixture cannot represent the bug | Stop before shipping; name the missing state or control surface needed for faithful verification. |

## 8. Handoff

Report:

- Symptom and exact reproduction route.
- Confirmed root cause and the evidence that ruled it in.
- Files changed and why each belongs to the repair.
- Build, install, launch, bridge-health, and test results.
- Pre/post fixture paths and the assertion that proves the fix.
- Any remaining verification gap or operational concern.
- Whether a commit was created; commit only when the user or repository workflow
  authorizes it, and stage the fix, fixture, and regression test together.
