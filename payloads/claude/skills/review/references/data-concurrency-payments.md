# Data, Concurrency, and Payments
Use this rubric when the diff changes persistence, migrations, shared state, background processing,
time-based behavior, webhooks, billing, or controlled external side effects.

## Persistence invariants

Model the data invariant before inspecting syntax. Determine which states are valid, which
transitions are legal, and what must remain true across failure and retry.

Interrogate the changed path:

- Are queries parameterized, scoped to the correct tenant or owner, and based on real schema names?
- Can a direct update, bulk operation, raw query, or conflict handler bypass validation, callbacks,
  auditing, or related writes that the invariant depends on?
- Does a read-modify-write sequence need a transaction, lock, uniqueness constraint, compare-and-set
  predicate, or idempotency key?
- Can a multi-step operation partially commit? If so, is partial state valid and recoverable?
- Do deletes, renames, type changes, and defaults preserve existing data and every reader?
- Will failures be surfaced, retried safely, and observable rather than swallowed?

Do not infer a missing field or index from a model file alone. Inspect migrations, schema snapshots,
generated clients, ORM metadata, and relevant database constraints. An application-level check is
not equivalent to a database invariant under concurrency.

## Migrations and deployment overlap

Review schema changes as a period when old code, new code, old data, and new data may coexist.

Establish:

- whether both old and new application versions tolerate the intermediate schema;
- whether existing rows satisfy new constraints before enforcement;
- whether backfills are bounded, restartable, idempotent, and observable;
- whether index and table operations can hold disruptive locks at expected scale;
- whether rollback is safe or whether the migration is intentionally forward-only with a recovery
  plan;
- whether removed or renamed data remains readable until all consumers have moved.

Judge operational risk using evidence about the database and deployment model. Do not prescribe
provider-specific online-DDL syntax without confirming support and version.

## Concurrency and conditional side effects

Construct at least one interleaving whenever two workers, requests, callbacks, or retries can touch
the same logical object. Trace the state observed by each participant and the writes or external
effects that follow.

Pay particular attention to:

- check-then-act flows whose condition can change before the write;
- find-or-create behavior without a matching unique constraint and duplicate handling;
- status transitions not conditioned on the expected prior state;
- locks held across network calls or other unbounded work;
- events, notifications, cache invalidations, or related-record updates that occur on only some
  branches;
- retry loops that repeat a non-idempotent effect or lose the original failure;
- cleanup, cancellation, or timeout paths that leave ownership or leases behind.

A race finding needs both competing paths and a plausible ordering. A theoretical mention of
"concurrency" without an interleaving is not a finding.

## Payment and webhook settlement

Treat an authentic webhook as evidence of what the provider sent, not proof that the application
settled the correct obligation. Trace provider event to internal order, account, amount, currency,
and terminal state.

Verify the settlement invariant:

- The event is authenticated using the exact bytes and current provider requirements.
- The provider object belongs to the expected merchant or connected account.
- Amount and currency match the internal obligation; identifiers cannot be rebound across users or
  orders.
- Only an allowed provider state can settle the obligation.
- Duplicate, delayed, and out-of-order events cannot duplicate fulfillment or move state backward.
- Claiming an event and applying the business transition are atomic enough for the storage model.
- The idempotency boundary covers every irreversible side effect, not only the database write.
- Refunds, disputes, cancellations, partial capture, and manual reconciliation cannot silently
  disagree with the application's settled state.
- Unknown or malformed events fail closed and remain diagnosable.

For money-moving findings, show the exact mismatch or replay path and the durable guard that is
missing. Do not equate a signature check with authorization to settle.

## Time, ordering, and distributed state

Check whether "today," expiry, ordering, or freshness is defined in the correct clock and timezone.
Look for windows that omit data at day boundaries, compare naive and aware timestamps, assume local
clock agreement, or use timestamps as uniqueness guarantees.

For queues, caches, and replicated state, ask which component is authoritative, how stale reads are
handled, and whether retries preserve ordering assumptions. Report a problem only when the stale or
reordered path produces a concrete incorrect outcome.

## Evidence standard
Support data findings with the changed statement and the schema, constraint, transition, or caller
that establishes the invariant. Support operational claims with repository configuration or clearly
labelled assumptions. Recommend the smallest guard that closes the demonstrated path, and name a
test or rehearsal that would prove it.
