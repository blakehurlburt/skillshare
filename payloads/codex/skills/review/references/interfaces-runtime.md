# Interfaces and Runtime

Use this rubric for APIs, events, schemas, enums, serialization boundaries, async code, external
services, release automation, distribution, or changes that may affect latency, capacity, or
resource use.

## Contract compatibility

Identify consumers before deciding that a contract change is safe. Inspect server and client code,
schemas, generated types, fixtures, documentation that functions as a contract, and versioning or
deprecation mechanisms.

Trace changes to:

- endpoint paths, methods, authentication, parameters, status codes, and error shapes;
- response, event, webhook, and message fields, including optionality and type;
- defaults, pagination, ordering, rate limits, and retry semantics;
- public functions, configuration keys, CLI flags, artifacts, and release names;
- mobile or external consumers that cannot move atomically with the producer.

A compatibility finding needs an identifiable consumer or an explicit compatibility promise. Do
not label every internal refactor as a breaking change.

## Enum and value completeness

When a value set changes, search for sibling values to discover every consumer rather than searching
only for the new value. Read switches, allowlists, filters, serializers, persistence mappings,
analytics, display code, and defaults. Determine whether an unknown-value fallback is intentional or
silently maps the new value to the wrong behavior.

Check both directions across boundaries: producer to consumer and stored value back to application.
Normalize types before hashes, signatures, cache keys, or equality checks when serialization can
turn numbers, booleans, nulls, or dates into different representations.

## Async, failures, and external services

Inspect event-loop paths for blocking file, process, network, database, sleep, or CPU work. Check
cancellation and timeout propagation, cleanup of tasks and resources, and whether shared clients are
used safely.

For external calls, reason about slow responses, retries, rate limits, malformed success responses,
partial success, and permanent failure. Retries need bounds, backoff appropriate to the protocol,
and idempotency where the operation has side effects. Error handling must preserve enough context to
diagnose failures without leaking sensitive data.

## Performance and capacity

Tie performance findings to a growth variable or a hot path. Determine what scales with records,
requests, payload size, tenants, DOM nodes, or artifact size.

Investigate:

- queries or remote calls inside loops and lazy associations that create N+1 behavior;
- unbounded queries, lists, queues, caches, recursion, payloads, uploads, or response bodies;
- missing indexes for new selective filters, joins, foreign keys, or ordering at relevant scale;
- repeated linear scans, nested loops, sorting, serialization, or parsing on growing collections;
- connection, file descriptor, memory, task, or temporary-file leaks;
- sequential independent I/O that creates avoidable latency;
- frontend bundle growth, fetch waterfalls, render churn, layout work, and oversized assets;
- release jobs that rebuild, upload, or publish incorrectly across platforms or retries.

Do not flag a complexity class without showing the input that can grow and the user-visible or
operational consequence. Do not prescribe memoization, parallelism, or an index without checking
correctness and write-cost tradeoffs.

## CI, release, and distribution

Treat automation as executable production code when it can publish, deploy, sign, or expose
artifacts. Verify toolchain versions, secret boundaries, artifact paths and names, platform matrices,
tag conventions, and idempotency of retries. Confirm a claimed distribution target actually has a
path to build and publish it.

Test-only workflow changes and internal tools do not need release machinery unless the repository
states otherwise.

## Evidence standard

Support interface findings with both sides of the contract. Support runtime findings with the
blocking or scaling operation and its calling context. When behavior depends on a library version,
runtime, or deployment platform, inspect local manifests and primary documentation before making a
specific recommendation.
