---
name: ios-fix
version: 1.1.0
description: Repair iOS bugs on a real device with reproducible evidence. (gstack)
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Grep
  - Glob
  - AskUserQuestion
triggers:
  - fix this ios bug
  - patch the iphone app
  - auto-fix the ios issue
---
<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->

## When to invoke this skill

Start from an `/ios-qa` finding or direct bug report, capture a restorable
pre-fix state, confirm the root cause, make a scoped recoverable change, rebuild
and redeploy, then prove the behavior with fresh device evidence and a regression
fixture. Use when asked to fix, patch, or auto-fix an iOS bug.

Voice triggers: “fix the iOS bug,” “patch the iPhone app,” and “auto-fix the iOS
issue.”

# Repair an iOS bug on a real device

Deliver a root-cause fix that survives the exact state which exposed the bug.
Do not report success from a build alone or from reasoning about what should
happen.

Set `SKILL_NAME=ios-fix`. Read
[`../../_shared/preamble.md`](../../_shared/preamble.md) once per session and
follow its per-invocation setup and completion telemetry each time.

## Evidence contract

- Before editing Swift, reproduce the bug on the real device and capture both
  `GET /state/snapshot` and `GET /screenshot`. Store them under
  `test/fixtures/ios-fix/<bug-slug>-pre.{json,png}` with a one-sentence oracle:
  what is wrong and what the user should see instead.
- Confirm the root cause with observed data flow, logs, state, or a focused
  experiment. A plausible code reading is a hypothesis, not evidence.
- Preserve the starting worktree. Record existing changes, isolate this patch,
  and never discard work that was present before the skill ran.
- Verify on the same device from the saved pre-fix state. A screenshot is useful
  evidence, but the assertion should target the broken behavior or state.

If the bug cannot be reproduced or the state cannot be captured faithfully,
stop before source edits and report the missing evidence.

## Repair loop

1. **Ground the report.** Read the `/ios-qa` finding when available. Reproduce
   the exact route, capture the evidence contract, and note the active build,
   device, and session.
2. **Trace and test a cause.** Follow the affected Swift view through its model,
   data source, and state mutation. Test the strongest hypothesis. Investigate
   alternatives rather than asking the user to choose between technical guesses.
3. **Bound the fix.** Choose the smallest change that removes the confirmed
   cause. Ask only when evidence leaves a product-behavior choice, the repair
   requires destructive state changes, or the scope materially exceeds a bug fix.
4. **Edit recoverably.** Keep user changes intact and maintain a clear way to
   remove only this attempt. Match the surrounding Swift style; avoid adjacent
   cleanup unless it is required by the root cause.
5. **Rebuild and redeploy.** Reuse the project's proven device workflow and wait
   for the bridge to reconnect before judging behavior. Do not assume a
   successful compile installed or launched the app.
6. **Prove the result.** Restore the pre-fix snapshot, repeat the original route,
   and check the oracle using fresh state, accessibility, and visual evidence as
   appropriate. Run the focused regression test and relevant build/test suite.
   Capture `<bug-slug>-post.png` when visual evidence matters.
7. **Keep the proof.** Add a real-device regression test at
   `test/fixtures/ios-fix/<bug-slug>.test.ts`, gated by
   `GSTACK_HAS_IOS_DEVICE=1`, and keep the snapshot, test, and fix together in
   the authorized commit or handoff.

When entering device control, build/deploy, recovery, or verification, read
[the device repair loop](references/device-repair-loop.md). It defines the
bridge capabilities, recoverability rules, failure handling, and evidence-led
handoff without duplicating `/ios-qa` setup.

## Stop conditions

- Stop after three disproven hypotheses or unsuccessful repair attempts. Report
  each result and the best remaining explanation; do not stack speculative edits.
- Stop if the bridge cannot restore an equivalent pre-fix state, the device is
  unavailable, or user changes cannot be separated safely.
- Never claim `DONE` without a successful build, fresh real-device reproduction,
  and regression evidence. Use `DONE_WITH_CONCERNS` when a stated verification
  gap remains.
