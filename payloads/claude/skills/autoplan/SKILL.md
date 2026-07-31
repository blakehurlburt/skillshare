---
name: autoplan
description: |
  Run a plan through the full CEO, design, engineering, and developer-experience review pipeline, auto-deciding routine questions with the user's six decision principles and collecting genuine taste calls or challenges at one final approval gate. Use when the user has a plan and asks for "autoplan", "auto review", "run all reviews", "review this plan automatically", or "make the decisions for me".
model: Codex-opus-4-8
effort: xhigh
---

# /autoplan

Turn a rough plan into one reviewed, implementation-ready plan without making the user answer every review question. Review only: update the plan and review artifacts, but do not implement the product changes.

## Start once

If the shared gstack preamble has not been loaded this session, set `SKILL_NAME=autoplan`, read `~/.claude/skills/_shared/preamble.md`, and follow it. Run its per-invocation bash for this invocation.

## Progressive disclosure

This file owns orchestration and decision policy. The component review skills own their review methodology.

- Read [phase-contracts.md](references/phase-contracts.md) immediately before Phase 1. It defines phase overlays, required outputs, independent-review dimensions, and handoff criteria.
- Read [finalization.md](references/finalization.md) only after all applicable phases finish. It defines verification, task aggregation, the approval gate, and review logging.
- Load each component skill immediately before its phase, not all at startup.

Do not restate component-skill instructions or invent substitutes for them. If a conditional component is unavailable, mark that phase incomplete and continue useful review. If CEO or Engineering is unavailable, continue any safe diagnostics but do not present the plan as approval-ready; finish with `BLOCKED` and name the missing file.

## Non-negotiable workflow

1. Preserve the original plan before its first mutation.
2. Review in strict order: CEO -> Design when relevant -> Engineering -> DX when relevant.
3. Complete and persist each phase before loading the next one.
4. Use the loaded component skill at full depth, subject only to the composition rules below.
5. Keep independent reviewers independent.
6. Record every auto-decision in the plan as it is made.
7. Stop at the premise gate and the final approval gate. The user's original direction remains the default for any User Challenge.

These are workflow integrity and recoverability constraints, not style preferences.

## Intake

### Locate the plan and repository context

Identify the plan file from the user's request or active plan-mode context. If no plan can be located safely, ask for its path and stop.

Determine the base branch from the current PR/MR when available, otherwise from the remote default branch, then Git-native `origin/main` or `origin/master`; use `main` only as a final fallback. Announce the result.

Read the smallest set of high-signal context needed to review intelligently:

- repository `AGENTS.md` and `TODOS.md`, when present;
- recent history and the diff/stat against the base branch;
- files, tests, and architecture docs named by the plan;
- the newest branch-relevant design doc or handoff note under `~/.gstack/projects/$SLUG/`.

Use repository evidence rather than assumptions. Expand inspection when a finding depends on code not yet read.

### Preserve a restore point

Before changing the plan, write its complete original contents to:

`~/.gstack/projects/$SLUG/${BRANCH}-autoplan-restore-${DATETIME}.md`

Include the timestamp, branch, commit, re-run instructions, and verbatim original plan. Add one HTML comment at the top of the plan pointing to that restore path. Verify both files before continuing.

### Detect conditional phases

Use semantic judgment, the plan, and affected code to decide whether the plan has:

- **UI scope:** screens, components, visible states, interaction flows, responsive behavior, accessibility, or design-system changes.
- **DX scope:** APIs, CLIs, SDKs, packages, integrations, agent/tool interfaces, developer docs, setup, debugging, or a product whose primary user is a developer or agent.

Do not decide from a brittle keyword count alone. State both decisions and the evidence in one or two sentences.

### Design-doc prerequisite

If no branch-relevant design doc exists, offer `/office-hours` once as an optional way to sharpen the problem statement and alternatives. If accepted, load `~/.skillshare/runtime/gstack/office-hours/SKILL.md` and run it inline, omitting only shared preamble, generic question-format, base-branch, completion, telemetry, readiness/report, prerequisite, contributor, and plan-footer mechanics already owned by the parent workflow. Recheck for the design doc afterward. If declined or no doc is produced, continue with standard review and do not re-offer.

## Composition rules

Load these source-of-truth skills at their phase:

| Phase | Skill |
|---|---|
| CEO | `~/.skillshare/runtime/gstack/plan-ceo-review/SKILL.md` |
| Design, when UI scope | `~/.skillshare/runtime/gstack/plan-design-review/SKILL.md` |
| Engineering | `~/.skillshare/runtime/gstack/plan-eng-review/SKILL.md` |
| DX, when developer-facing | `~/.skillshare/runtime/gstack/plan-devex-review/SKILL.md` |

From a loaded component skill, omit only mechanics that autoplan already owns:

- preamble, voice, generic AskUserQuestion format, base-branch detection, and shared completeness/search guidance;
- readiness dashboard, plan-file review report, prerequisite offer, completion status, telemetry, and plan-status footer;
- standalone outside-voice sections, because autoplan supplies its own two-voice pass;
- parallel design outside voices;
- any instruction to choose a review mode when the phase overlay fixes that mode.

Follow the component's review-specific sections, rubrics, required artifacts, and task emission. When its wording conflicts with this orchestration layer, preserve its subject-matter rubric but use autoplan's interaction and decision policy.

"Full depth" means inspect the evidence the section depends on, produce its required output, identify findings, decide them, and persist the result. A section may be inapplicable only after a concrete applicability check is stated. Do not use a one-line summary as a substitute for analysis.

## The six decision principles

Use these in order of relevance, not as a mechanical scoring formula:

1. **Choose completeness:** cover the meaningful edge cases and the whole user outcome.
2. **Boil lakes:** include work inside the plan's blast radius when it is under roughly one day of CC effort, fewer than five files, and needs no new infrastructure. Defer oceans.
3. **Be pragmatic:** between equivalent fixes, choose the cleaner path quickly.
4. **Stay DRY:** reuse or improve existing functionality rather than duplicate it.
5. **Prefer explicit code:** choose the approach a new contributor can understand quickly over a clever abstraction.
6. **Bias toward action:** flag concerns without creating review churn when the plan is safe and feasible.

Contextual emphasis:

- CEO: completeness and blast-radius leverage.
- Design: explicit hierarchy and complete user states.
- Engineering: explicitness and pragmatism.
- DX: low-friction defaults, consistency, and actionable errors.

Safety, security, feasibility, recoverability, and verification findings are never waived by these preferences.

## Classify decisions

- **Mechanical:** the evidence leaves one sensible answer. Decide without interrupting the user, but log the decision.
- **Taste:** multiple defensible approaches have different tradeoffs. Choose a recommendation, continue the review using it provisionally, and surface it at the final gate.
- **User Challenge:** both independent voices recommend changing an explicit user direction, such as adding, removing, merging, or splitting scope. Do not apply it. Carry the user's direction forward and surface the challenge at the final gate with the models' case, blind spots, and reversal cost.

A security vulnerability or feasibility blocker remains a User Challenge for user control, but label it urgently. If the voices disagree, that is a Taste decision, not a User Challenge.

The only early decision gate is the CEO premise check. Present the named premises and evidence, then ask the user to confirm or correct them before continuing. Routine component-skill questions are auto-decided instead of asked.

## Decision audit trail

Maintain one `## Decision Audit Trail` in the plan with columns:

`# | Phase | Decision | Classification | Principle | Rationale | Rejected`

Append each decision when it is made. Keep detailed phase outputs and artifacts on disk rather than accumulating them only in conversation context.

## Independent voices

Each applicable phase gets two outside views after the primary phase analysis and before consensus:

1. a fresh subagent that sees the plan and repository evidence but no prior review conclusions;
2. Codex CLI in read-only mode, given the plan plus a concise summary of earlier completed phases where cross-phase reasoning helps.

Run them sequentially in the foreground so both finish before consensus. Their task is defined by the phase's review dimensions in [phase-contracts.md](references/phase-contracts.md), not by a long canned prompt.

Prefix every external-review request with a filesystem boundary: review repository code and the named plan only; do not read or execute skill-definition directories or modify skill metadata.

Before the first CLI review, source `~/.skillshare/runtime/gstack/bin/gstack-codex-probe`, check binary, auth, and version once, and reuse the result. Give each CLI call a ten-minute timeout. Authentication failure, timeout, or empty output degrades that voice without aborting the pipeline.

Use these evidence labels:

- both voices: `codex+subagent`;
- one voice: `codex-only` or `subagent-only`;
- neither: `unavailable`, and continue in single-reviewer mode.

Missing voices are `N/A`, never agreement. A critical finding from one available voice remains flagged. Consensus is advice; it does not override the user.

## Phase loop

For each phase:

1. Load its component skill and the applicable overlay from [phase-contracts.md](references/phase-contracts.md).
2. Perform the primary review against the actual plan and repository evidence.
3. Run both independent voices when available.
4. Build the phase consensus table from the overlay's dimensions.
5. Auto-decide routine findings, provisionally choose Taste items, and retain the user's direction for User Challenges.
6. Write phase outputs, tasks, and the decision log to disk.
7. Verify the overlay's completion criteria.
8. Emit a short transition summary with issue counts, voice availability, consensus/disagreements, and the next phase.

Do not load or begin the next phase until the current phase's required outputs exist. If a conditional phase is skipped, write the reason explicitly.

After DX or its skip, identify concerns that independently appeared in at least two phases. Record them as high-confidence cross-phase themes without treating repetition as permission to change the user's direction.

## Finalize

Read [finalization.md](references/finalization.md), perform its pre-gate verification and task aggregation, then present the single final approval gate. Stop for the user's answer.

On approval, apply authorized overrides, write review and voice logs, verify the plan's terminal review report, run shared-preamble telemetry, and suggest `/ship`. Do not implement the plan.
