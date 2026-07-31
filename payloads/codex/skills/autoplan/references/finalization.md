# Autoplan finalization

Read this file only after all applicable review phases have completed or been explicitly skipped.

## 1. Verify before the gate

Inspect the plan, conversation outputs, and artifacts. Do not rely on memory alone.

Verify that:

- the restore point exists and the plan links to it;
- each applicable phase has its completion summary, independent-voice status, consensus table, and implementation tasks;
- the CEO premise gate passed;
- conditional-phase skips include evidence;
- required diagrams, registries, scorecards, and the engineering test-plan artifact exist;
- `NOT in scope`, `What already exists`, and cross-phase themes are present;
- the Decision Audit Trail contains one row per auto-decision, Taste item, and User Challenge;
- every deferred item is in `TODOS.md` with enough context to resume;
- User Challenges have not been silently applied.

Use the phase-specific required-output lists in [phase-contracts.md](phase-contracts.md). If something is missing, return to that phase and produce it. Retry verification at most twice; after that, proceed with a prominent warning naming the incomplete items.

## 2. Aggregate implementation tasks

Use the per-phase `tasks-{phase}-*.jsonl` artifacts in `~/.gstack/projects/$SLUG/`.

1. Scope records to the current branch and commits among the latest five on that branch.
2. For each phase, retain only its latest `run_id`.
3. Deduplicate exact matches by component, sorted file list, and title.
4. For duplicates, keep the highest priority; break ties by phase order: CEO, Design, Engineering, DX.
5. Sort the final list by priority `P1`, `P2`, `P3`, then phase order.
6. Render each task with ID, priority, human/CC effort, component, title, source finding, and files.

Use `jq` so JSON strings are parsed safely. Do not hand-roll JSON. If `jq` is unavailable, say aggregation was skipped and preserve links to the phase artifacts. Distinguish "phase ran with zero tasks" (empty artifact) from "phase did not produce an artifact."

## 3. Present one final approval gate

Lead with `## /autoplan Review Complete`, then include only the sections that contain useful information:

- **Plan Summary:** one to three sentences.
- **Decisions Made:** total, auto-decided, Taste, and User Challenge counts.
- **User Challenges:** for each, state the user's direction, both reviewers' recommendation, reasoning, missing context, and cost if the recommendation is wrong. Warn when both reviewers identify a security or feasibility risk. State that the user's original direction stands unless changed explicitly.
- **Your Choices:** for each Taste item, give the provisional recommendation, governing principle, viable alternative, and downstream consequence.
- **Auto-Decided:** count plus pointer to the plan's audit trail.
- **Review Scores:** primary results, voice summaries, and consensus counts for every phase; name skipped phases.
- **Cross-Phase Themes:** concerns independently repeated across phases, or state that none repeated.
- **Deferred to TODOS.md:** item summaries and reasons.
- **Implementation Tasks:** the aggregated task list.
- **Verification Warnings:** only when the pre-gate check remained incomplete after retries.

Manage cognitive load: omit empty challenge/choice sections; list up to seven Taste items flat, otherwise group by phase and warn that the plan contains unusually high ambiguity.

Ask the user to choose one of these actions:

- **Approve as-is:** accept provisional Taste recommendations and retain the user's original direction for every User Challenge unless the user explicitly accepts a challenge.
- **Approve with overrides/challenge responses:** specify changes, apply them, update affected outputs, and re-present the gate.
- **Interrogate:** answer the requested decision, then re-present the gate.
- **Revise:** update the plan and rerun only affected phases. Scope/premise changes restart at CEO; design changes at Design; architecture/test changes at Engineering; DX-only changes at DX. Limit to three revision cycles before asking how to proceed.
- **Reject:** leave the restore point intact and stop.

Stop after presenting this gate. Do not write approval logs or suggest shipping until the user approves.

## 4. On approval

Apply authorized Taste overrides and accepted User Challenges. Recheck any dependent phase output instead of making isolated text substitutions. Mark the plan `APPROVED` only when its outputs and audit trail agree with the final choices.

### Review logs

Write the component logs expected by the review dashboard, using real counts and the current short commit:

- `plan-ceo-review`: status, unresolved, critical gaps, mode `SELECTIVE_EXPANSION`, `via: autoplan`, commit.
- `plan-eng-review`: status, unresolved, critical gaps, issues found, mode `FULL_REVIEW`, `via: autoplan`, commit.
- `plan-design-review`, when run: status, unresolved, `via: autoplan`, commit.
- `plan-devex-review`, when run: status, initial/overall score, product type, current/target TTHW, unresolved, `via: autoplan`, commit.

Write one `autoplan-voices` log per phase that ran with status, source (`codex+subagent`, `codex-only`, `subagent-only`, or `unavailable`), phase, confirmed/disagree counts, `via: autoplan`, and commit.

Use `~/.skillshare/runtime/gstack/bin/gstack-review-log` and valid JSON. Status is `clean` only when no unresolved issue or critical gap remains; otherwise use `issues_open`.

### Terminal plan report

Run `gstack-review-read` and update the plan's `## GSTACK REVIEW REPORT` using the component skills' report schema. The report must be the final `##` heading in the plan and must contain the Runs/Status/Findings table, applicable Codex and cross-model notes, unresolved count, and verdict.

If an older report exists anywhere, remove it before appending the new report at the end. Re-read the file and verify the terminal heading and required fields. Retry once after a concurrent-edit mismatch; do not claim completion if the report remains stale.

### Finish

- Write shared-preamble telemetry with the actual outcome and whether browsing was used.
- Report completion using the shared status protocol and cite the plan, test-plan artifact, and restore point.
- Suggest `/ship` as the next step.
- Do not implement the reviewed plan as part of `/autoplan`.
