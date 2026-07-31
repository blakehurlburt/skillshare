# Testing and Maintainability

Use this rubric for behavioral changes, test changes, plan-completion questions, and structural
concerns that can conceal defects or make the changed behavior unsafe to evolve.

## Tests as executable claims

Map each material changed behavior to the smallest test that could falsify it. Prioritize tests for
authorization denial, invalid input, external failure, retry, duplicate delivery, cancellation,
empty and boundary values, concurrency, and irreversible side effects. A happy-path test is not
evidence for a failure-path invariant.

Read existing tests before claiming a gap. Account for parameterized, inherited, integration, and
contract tests. A missing unit test is not a finding when stronger coverage proves the behavior.
Conversely, a touched test file is not proof that the new branch is exercised.

Review tests themselves for:

- assertions that can pass without the intended side effect or state transition;
- mocks that replace the behavior under review or make an impossible environment;
- shared mutable state, order dependence, uncontrolled clocks, randomness, locale, or real network
  calls;
- sleeps and timing margins that hide races or create flakiness;
- snapshots or broad assertions that fail to protect the relevant contract;
- changed expectations that merely bless a regression.

Recommend a test by naming setup, action, and observable assertion. Include code only when the user
asks for implementation.

## Completeness and scope

Compare the diff with supported intent from the request, PR or MR description, plan, spec, and
commits. Distinguish:

- a requirement absent from the implementation;
- a requirement implemented differently but equivalently;
- an intentionally deferred item;
- an out-of-scope change that increases blast radius;
- external state that the repository cannot verify.

Do not turn every unchecked plan box into a defect. Show why the missing piece affects the stated
goal. Mark external or cross-repository claims as unverified unless they were actually inspected.

## Maintainability as defect risk

Report maintainability only when it creates a credible correctness, operability, or future-change
risk in the reviewed behavior. Look for duplicated state-transition logic, stale comments that
misdirect callers, dead branches masking incomplete work, string coupling across components,
conditional side effects, and module-boundary violations that bypass required enforcement.

Avoid findings for harmless redundancy, naming taste, comment density, small helpers, abstract
purity, or a magic number without evidence that it can drift or is used inconsistently. Match the
repository's existing idiom.

## Documentation

Treat documentation as a contract when users, operators, or integrators rely on it. Report staleness
when the diff changes commands, configuration, APIs, workflows, or behavior that the documentation
actually describes. Do not ask for documentation merely because code changed.

## Evidence standard

For a test finding, cite the changed behavior, the relevant existing tests searched, and the failure
that would escape. For scope or structural findings, cite the intent or invariant and the code that
deviates. Prefer one high-value test or refactor direction over a generic request for more coverage
or cleanup.
