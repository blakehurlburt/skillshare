---
name: review
description: Review a branch, pull request, merge request, commit range, or working-tree diff before landing. Produce evidence-backed, false-positive-resistant findings across correctness, scope, data and SQL safety, concurrency, security and LLM trust boundaries, payment settlement, API compatibility, tests, and performance. Use when the user asks for a code review, PR review, pre-landing review, diff check, merge-safety assessment, or an independent review pass. This skill is review-only unless the user separately authorizes fixes or external actions.
---

# Review

## Activate the shared preamble

If it has not been loaded this session, set `SKILL_NAME=review`, read
`~/.claude/skills/_shared/preamble.md`, and follow it.

## Contract

Find defects that matter in the behavior introduced by the review range. Prefer a short report of
verified problems over a long inventory of suspicions. Match review depth to blast radius,
irreversibility, novelty, trust boundaries, external side effects, and concurrency risk rather than
line count.

Review is read-only by default. Do not edit source, create TODOs, commit, push, merge, post review
comments, reply to bots, or persist review decisions unless the user separately asks for that action.
Read-only inspection and proportionate local verification are in scope.

## Establish the review boundary

Resolve the range from the user's request first. Otherwise use PR or MR metadata when available,
then the remote default branch, then a clearly identified local fallback. Compare the branch from
its merge base so unrelated changes that landed on the base are excluded. Include staged and
unstaged work when the request is about the current worktree; otherwise honor the named commit or
remote range.

Record the base, head, and whether worktree changes are included. Refresh remote metadata only when
staleness could change the result and doing so is appropriate in the current environment. If no
changes remain in scope, say so and stop.

Infer intended behavior from the user's request, PR or MR description, an active plan or spec,
commit messages, and nearby repository guidance. State material ambiguity instead of inventing
requirements. Treat scope drift and omitted requirements as review findings only when intent is
supported by evidence.

## Build a change map

Read the complete diff before judging it. Then inspect the full changed functions or modules and
the smallest useful neighborhood outside the diff: callers, consumers, schemas, migrations,
configuration, tests, and sibling enum values. Follow data and side effects across boundaries. Do
not review the whole repository by habit; expand only when a claim needs it.

Identify:

- behavior and invariants that changed;
- persisted or externally visible state affected;
- inputs that cross trust boundaries;
- compatibility surfaces and downstream consumers;
- failure, retry, duplicate, cancellation, and partial-success paths;
- tests or checks that can confirm the intended behavior.

## Load the relevant rubrics

Read each selected reference completely before applying it. A change may require several.

- Persistence, migrations, background work, concurrency, time windows, webhooks, or money:
  [data, concurrency, and payments](references/data-concurrency-payments.md)
- Authentication, authorization, untrusted input, LLMs, subprocesses, files, URLs, secrets, or
  cryptography: [security and LLM trust](references/security-llm.md)
- APIs, events, schemas, enums, async code, external services, CI or release paths, or hot paths:
  [interfaces and runtime](references/interfaces-runtime.md)
- Behavioral code or test changes, missing requirements, or maintainability concerns that could
  cause defects: [testing and maintainability](references/testing-maintainability.md)
- User interface code: [frontend](references/frontend.md)

Skip a rubric when its risk surface is absent. The references are lenses, not issue quotas.

## Develop findings

Start from the invariant that may fail, not from a pattern name. Trace a concrete execution path
from the changed code to an observable consequence. Search for safeguards and contradictory
evidence before reporting. A finding should survive the strongest reasonable argument that the
code is already safe.

Use this internal finding interface:

```text
location       exact changed line or the narrowest responsible range
invariant      property the code must preserve
failure_path   inputs and state transitions that violate it
evidence       quoted code plus supporting callers, schema, tests, or docs
impact         concrete user, data, security, financial, or operational consequence
recommendation smallest viable direction; do not prescribe an unverified API
verification   test or check that would prove the repair
confidence     how directly the evidence establishes the claim
```

Do not emit a finding without precise evidence. For absence claims, name the searched definitions
and consumers. For races, show the competing operations. For schema or field claims, inspect the
source that creates the symbol, including migrations, generated schemas, ORM metadata, or
descriptors. For test gaps, name the unprotected behavior and why existing tests do not exercise it.

When a recommendation depends on version-specific framework or library behavior, verify it against
the installed version and primary documentation when practical. If it remains uncertain, narrow the
claim or report the uncertainty instead of presenting folklore as fact.

## Use independent review when it adds signal

For high-blast-radius, cross-cutting, security-sensitive, payment, migration, or unusually ambiguous
changes, use an independent reviewer if agents or a second model are available and the extra pass is
worth the cost. Give the reviewer the raw review boundary, repository access, and only the relevant
rubric. On its first pass, do not disclose the primary findings. Reproduce every returned claim
yourself before including it. Agreement raises priority, but does not replace evidence.

## Verify proportionately

Run the narrowest checks that can falsify the strongest claims: focused tests, type or schema checks,
linters, static analysis, or a targeted reproduction. Expand to broader suites when risk and runtime
justify it. Distinguish failures introduced by the diff from pre-existing or environmental failures.
Never claim coverage, safety, or successful verification without naming the evidence.

## Finalize

After drafting findings, read [finalization and reporting](references/finalization.md) completely.
Use it to deduplicate, challenge, prioritize, and format the report. Report no confirmed findings
when that is the result; do not manufacture nits to make the review look busy.
