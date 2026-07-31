# Failure-mode field guide

Read only the section that matches the active investigation. These are prompts for selecting evidence, not substitutes for tracing the actual system.

## Evidence quality

Prefer evidence closest to the failure mechanism:

1. A controlled reproduction with captured inputs and outputs.
2. A focused check that fails for the same causal reason.
3. A runtime trace or state snapshot from the failing path.
4. A comparison of effective configuration, environment, or persisted state.
5. Static code reasoning tied to observed behavior.
6. Similar incidents, generic pattern matches, or undocumented assumptions.

Lower-fidelity evidence can guide the next probe but rarely confirms a root cause by itself. Correlation in time or location is not causation.

## Intermittent or concurrent failures

- Preserve timing, ordering, correlation identifiers, retries, and process boundaries.
- Compare successful and failing executions under controlled repetition.
- Inspect shared mutable state, atomicity, cancellation, lifecycle, queueing, and clock assumptions.
- Change one timing or concurrency variable at a time. A probe that merely makes the symptom disappear may be masking the race.

## Environment or configuration drift

- Compare effective runtime values rather than configuration files alone.
- Check runtime and dependency versions, flags, permissions, locale and time settings, filesystem behavior, service topology, and data shape where relevant.
- Explain why the difference changes the failing path. Do not stop at “the environments differ.”

## External integrations

- Establish the contract at the boundary: request, response, status, timeout, retry, idempotency, and authentication state.
- Capture sanitized wire-level evidence when possible and distinguish local construction errors from remote behavior.
- Check whether retries, partial success, stale credentials, version changes, or error translation hide the original failure.
- Treat vendor documentation and known issues as hypotheses until the local behavior matches their stated conditions.

## Persisted state or corruption

- Identify the invariant that was violated and trace every writer capable of violating it.
- Inspect transaction boundaries, callbacks, migrations, partial failures, and repair/retry paths.
- Preserve recoverable evidence before any cleanup or repair. Data mutation requires explicit authority.
- Separate the cause of bad state from the later code path that detects or crashes on it.

## Dependency or regression failures

- Narrow the known-good and known-bad states using history, lockfiles, release notes, or a bisect when the signal justifies it.
- Reduce version and code changes independently when possible.
- Confirm that reverting or isolating a change affects the same causal mechanism, not only the visible symptom.

## Performance or resource failures

- Measure before optimizing. Capture latency distribution, throughput, input size, saturation, allocation, and contention relevant to the symptom.
- Separate slow work from waiting, retry amplification, queue buildup, leaks, and hard resource limits.
- Compare against a known-good baseline and test scaling behavior rather than relying on one profile sample.

## Production-only or unreproducible failures

- Preserve the strongest available artifacts: exact timestamps, traces, logs, state snapshots, request shape, deployment version, and surrounding events.
- Identify the observation that would most reduce uncertainty and prefer narrowly scoped, privacy-conscious instrumentation.
- If instrumentation or operational changes are outside the user's authority, propose them and stop before applying them.
- Do not relabel a speculative change as a verified fix. State what could and could not be reproduced.
