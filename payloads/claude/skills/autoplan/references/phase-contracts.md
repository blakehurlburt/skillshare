# Autoplan phase contracts

Read this file immediately before Phase 1. The loaded component skills remain the source of truth for detailed rubrics. These overlays define how autoplan composes them.

## Shared phase contract

For every applicable phase:

- Use repository evidence and the plan's affected files, not the plan alone.
- Preserve the component skill's required diagrams, registries, scores, artifacts, and task JSONL.
- For a section with no findings, name what was examined and why it passed.
- Auto-decide component questions using autoplan's six principles. Log the decision instead of asking.
- Present explicit user-direction changes only as User Challenges at the final gate.
- Run the fresh subagent first, then the read-only Codex CLI voice when available.
- Give the fresh subagent only the plan, repository, reviewer role, and dimensions below. Give the CLI voice a concise prior-phase summary when useful.
- Produce a consensus table with one row per dimension. Mark `CONFIRMED`, `DISAGREE`, or `N/A`; do not infer agreement from silence.
- Persist all required outputs before announcing phase completion.

## Phase 1: CEO review

Load `plan-ceo-review/SKILL.md` and use **SELECTIVE EXPANSION** mode.

### Decision overlay

- Test named premises and evidence first. Present them to the user for confirmation before proceeding. This is the only pre-final approval gate.
- Compare at least two real implementation approaches. Favor completeness when the additional scope is a lake; favor explicitness when outcomes are equivalent.
- Include safe expansions inside the blast radius and under roughly one day of CC effort. Defer larger or unrelated expansions to `TODOS.md`.
- Treat close approaches, borderline blast radius, and valid cross-model disagreement as Taste.
- Treat agreement by both voices to change the user's explicit structure or scope as a User Challenge.
- Run every applicable CEO review section. Run its design section only when UI scope was detected.

### Independent-review dimensions

1. Are the premises supported?
2. Is this the right problem and framing?
3. Is scope calibrated to the outcome?
4. Were meaningfully different approaches considered?
5. Are market, competitive, or adoption risks relevant and covered?
6. Does the plan move toward a sound six- to twelve-month state?

The independent reviewers should identify strategic blind spots, their severity, and a concrete correction. They should not praise or restate the plan.

### Required persisted outputs

- premise challenge and user confirmation;
- existing-code leverage map;
- current -> plan -> twelve-month ideal diagram and dream-state delta;
- implementation alternatives with effort, risk, tradeoffs, and reuse;
- mode-specific scope decisions and temporal interrogation;
- all applicable component review sections;
- `NOT in scope` and `What already exists`;
- Error & Rescue Registry and Failure Modes Registry, including critical gaps;
- CEO completion summary and implementation tasks;
- both voice outputs or explicit degradation labels;
- six-row consensus table;
- decision-log rows for every CEO decision.

Phase 1 is complete only after these outputs are in the plan/artifacts and the premise gate has passed.

## Phase 2: Design review

Run only for UI scope. Load `plan-design-review/SKILL.md` and assess every relevant design dimension.

### Decision overlay

- Fix missing states, broken hierarchy, accessibility gaps, or clear design-system mismatches when the correction is supported by evidence.
- Treat genuinely aesthetic choices or competing interaction models as Taste.
- Treat cross-model agreement to add/remove user-visible scope as a User Challenge.
- Use `DESIGN.md` and existing strong product patterns as references when available.

### Independent-review dimensions

1. Is the information hierarchy intentional?
2. Are loading, empty, error, success, partial, and stale states specified?
3. Is the end-to-end user journey coherent?
4. Are decisions concrete enough to implement without generic UI fill-in?
5. Are responsive and accessibility behaviors specified?
6. Does the plan align with the product's design language?
7. Which unresolved choice would most damage implementation quality?

### Required persisted outputs

- scope/completeness assessment and existing-pattern map;
- all seven component passes with scores and decisions;
- state coverage and user-flow artifacts required by the component skill;
- both voice outputs or degradation labels;
- seven-row design consensus/litmus scorecard;
- design completion summary and implementation tasks;
- decision-log rows for every design decision.

If skipped, persist `Phase 2 skipped: no UI scope`, with the evidence used for that decision.

## Phase 3: Engineering review

Load `plan-eng-review/SKILL.md`. This phase is always required.

### Decision overlay

- Read actual referenced code and tests before judging architecture or coverage.
- Prefer explicit designs and repository-native patterns over new abstraction.
- Include every relevant test/eval suite. A test gap must be added or explicitly deferred with rationale.
- Do not reduce scope merely to make review easier. Use the CEO-approved scope as the baseline.
- Create the test-plan artifact under `~/.gstack/projects/$SLUG/` using the component skill's naming contract.
- Collect deferred work from all completed phases in `TODOS.md` using the component skill's format.

### Independent-review dimensions

1. Are boundaries, ownership, and dependencies sound?
2. Does the test plan cover new paths and failure behavior?
3. Are performance and scaling risks addressed proportionately?
4. Are security boundaries and input validation adequate?
5. Are error, partial, nil, empty, and retry paths explicit?
6. Is rollout, migration, and rollback risk manageable?

### Required persisted outputs

- scope challenge grounded in code and an existing-code map;
- architecture/dependency ASCII diagram;
- code-quality and performance findings;
- complete test diagram covering each new UX flow, data flow, branch, async path, integration, and error path;
- coverage mapping for every item and relevant eval suites;
- test-plan artifact verified on disk;
- Failure Modes Registry with critical-gap flags;
- `NOT in scope`, `What already exists`, and `TODOS.md` updates;
- engineering completion summary and implementation tasks;
- both voice outputs or degradation labels;
- six-row engineering consensus table;
- decision-log rows for every engineering decision.

Phase 3 cannot complete if the test review was inferred from memory or compressed into a general assurance.

## Phase 3.5: DX review

Run only for developer-facing scope. Load `plan-devex-review/SKILL.md` and use **DX POLISH** mode.

### Decision overlay

- Infer the primary developer persona from the product and docs.
- Benchmark externally when current comparisons materially affect the review and web access is available; otherwise use explicit reference benchmarks.
- Reduce time-to-hello-world and setup steps where feasible.
- Require actionable errors that communicate the problem, likely cause, and recovery.
- Prefer consistent, guessable API/CLI names and sensible defaults.
- Treat opinionated defaults versus flexibility and similar product choices as Taste.
- Treat agreed additions/removals to developer-facing scope as User Challenges.

### Independent-review dimensions

1. Can the intended developer reach a working result quickly?
2. Are API/CLI names and defaults discoverable and consistent?
3. Are error messages actionable?
4. Are docs findable, complete, and usable?
5. Is the upgrade and migration path safe?
6. Is local development and debugging friction proportionate?

### Required persisted outputs

- product type, persona, initial score, and time-to-hello-world assessment;
- nine-stage developer journey map;
- first-person developer empathy narrative;
- all eight component dimensions with scores and decisions;
- DX scorecard and implementation checklist;
- both voice outputs or degradation labels;
- six-row DX consensus table;
- DX completion summary and implementation tasks;
- decision-log rows for every DX decision.

If skipped, persist `Phase 3.5 skipped: no developer-facing scope`, with the evidence used for that decision.

## Cross-phase synthesis

After the last applicable phase:

- list concerns independently found in two or more phases;
- explain whether they reinforce one fix or reveal a tradeoff;
- carry unresolved Taste items and User Challenges to the final gate;
- ensure every accepted/deferred finding appears in the audit trail and implementation tasks or `TODOS.md` as appropriate.
