---
name: investigate
description: |
  Diagnose software defects through evidence-led root-cause analysis, then implement and verify a fix only when the user asks for one. Use for bug reports, unexpected behavior, exceptions, stack traces, regressions, 500 errors, intermittent failures, and questions about why something stopped working.
---

# Investigate

## Activate the shared preamble

If it has not been loaded this session, set `SKILL_NAME=investigate`, read `~/.claude/skills/_shared/preamble.md`, run its per-skill block, and follow its directives.

## Contract

Find the causal mechanism before changing behavior. A nearby defect, suspicious diff, or familiar pattern is not a root cause unless it explains the reported symptom and survives a discriminating check.

Honor the user's requested scope:

- For diagnosis, explanation, review, or status, inspect and report without editing code or creating instrumentation.
- For a requested fix, investigate first, then implement only after the evidence supports a root cause.
- Do not expand into adjacent cleanup or refactoring. Ask before actions that need new authority, such as mutating production data, restarting shared services, deploying instrumentation, or changing systems outside the stated scope.

## Investigation state

Maintain a compact evidence ledger, using whatever medium fits the task:

- **Symptom and baseline:** observed behavior, expected behavior, environment, frequency, and known-good state.
- **Evidence:** exact observation and its source. Keep facts separate from interpretation.
- **Hypothesis:** a causal mechanism, not just a suspect file or component.
- **Prediction:** what should be observable if the hypothesis is true.
- **Probe and result:** the least disruptive check that can distinguish this hypothesis from alternatives; record whether it supports, contradicts, or leaves the hypothesis unresolved.
- **Confidence and uncertainty:** what is established, what is inferred, and what evidence is still missing.

Update this state as evidence arrives instead of accumulating an unranked list of possibilities.

## Workflow

### Establish the failure

Clarify the smallest set of missing facts that would change the investigation. Inspect the actual error, stack, affected path, inputs, environment, and recent change window as relevant.

Reproduce the original symptom with the smallest faithful case before implementing a fix. Capture a failing baseline. When an exact reproduction is unavailable, seek the closest high-fidelity evidence: a focused failing test, runtime trace, persisted state, effective configuration, or another artifact that exposes the causal mechanism. Do not turn inability to reproduce into permission to guess.

Trace data and control flow from the observed failure toward its inputs and state changes. Read enough surrounding code to understand contracts and boundaries. Use history, project notes, dependency documentation, or external research when they can answer a live question; do not perform them as ceremony. Sanitize proprietary data, credentials, identifiers, paths, queries, and infrastructure details before external search.

For intermittent, environment-specific, integration, state, dependency, performance, or production-only failures, read [references/field-guide.md](references/field-guide.md) and load only the relevant section.

### Test hypotheses

Form one strong hypothesis or a small ranked set. For each, state the mechanism and a falsifiable prediction, then choose the cheapest safe probe with the best power to distinguish competing explanations. Prefer existing observations and reversible diagnostics; add temporary instrumentation only when the user's scope permits edits.

Treat an inconclusive result as inconclusive. Discard contradicted hypotheses and revise the causal model rather than patching around them. If several reasonable hypotheses fail, revisit the symptom boundary, assumptions, and architecture before continuing. Report the missing evidence or access plainly when further progress depends on it.

### Conclude the diagnosis

Call a root cause confirmed only when evidence connects the mechanism to the symptom and meaningfully separates it from plausible alternatives. Explain where the failure originates, how it propagates, and why it appeared under the reported conditions. Label a best-supported but incomplete explanation as likely, with its remaining uncertainty.

For a diagnosis-only request, stop here and report the evidence. Do not implement a fix implicitly.

### Implement when requested

Make the smallest coherent change that removes the causal mechanism and matches the surrounding code. Preserve unrelated user work and avoid opportunistic refactors.

Add or strengthen a regression check that demonstrates the failure without the fix and succeeds with it. Run verification proportionate to the affected surface, including the focused check and the original reproduction; broaden to integration or full-suite tests when the risk and project shape warrant it. Remove temporary diagnostics unless retaining them is an intentional, scoped part of the solution.

If implementation reveals a materially larger root cause or blast radius, pause and explain the new evidence before expanding the change.

## Report

Lead with the outcome, then state:

- the symptom and root cause, or the best-supported hypothesis and confidence;
- the decisive evidence and rejected alternatives that matter;
- any change made, with precise file references;
- the original reproduction and regression verification results;
- residual uncertainty, operational follow-up, or the exact blocker.

Use the completion status from the shared preamble. Never claim a fix is verified when the original failure or an equivalent regression check could not be exercised.
