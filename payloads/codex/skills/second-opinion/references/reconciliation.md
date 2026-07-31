# Reconcile an Independent Opinion

Read this only after the cold Codex pass. Comparing first contaminates the independent review.

## Verify findings

For each consequential claim:

1. Locate the cited code, artifact, or decision constraint.
2. Reproduce with a safe focused check when practical.
3. Mark the claim `supported`, `plausible`, `disputed`, or `unverified`.
4. Separate observed behavior from inference and note scope limitations.

Do not accept a claim because two models agree. Do not reject it merely because it conflicts with
your initial view. Evidence and user constraints decide.

## Compare without flattening disagreement

Normalize findings by underlying cause and user impact, not wording. Count overlap only when both
reviews identify the same failure mechanism or decision constraint. Report:

- common findings;
- Codex-only findings;
- caller-only findings;
- direct disagreements and the evidence behind each position;
- unresolved questions and the cheapest useful check.

If useful, report an agreement rate as `shared findings / unique findings`, and state that it is a
descriptive signal rather than a confidence score.

## Present the result

Use the smallest structure that preserves the decision:

1. **Independent report:** Codex's complete final report, with its uncertainty intact.
2. **Verification:** checks performed and the status of high-impact claims.
3. **Disagreements:** where your assessment differs and why.
4. **Recommendation:** the next action and the specific evidence that makes it preferable to the
   main alternative.
5. **User decision:** the choices still open to the user.

For review mode, call the gate `fail` only for a supported blocking finding. Use `pass with
concerns` for non-blocking or unresolved findings, and `incomplete` for failed or partial runs.
Never derive a clean pass from missing output.

## Logs and plan reports

Logging and plan-file updates are mutations. Perform them only when the invoking workflow or the
user explicitly authorizes those writes; otherwise show the same information in conversation.

When an active gstack plan workflow authorizes review logging:

1. Append the `codex-review` result with `gstack-review-log`, including timestamp, status, gate,
   finding count, fixed count, and current commit.
2. Run `gstack-review-read` only after the cold pass, then reconcile earlier reviews.
3. If an active plan file is explicitly in context and report updates are authorized, replace any
   existing `## GSTACK REVIEW REPORT` and append the refreshed report as the final `##` section.
4. Include runs, status, and findings for each review; add Codex, cross-model, unresolved, and
   verdict lines only when applicable.
5. Re-read the plan and confirm the report is the final heading. Do not change any other plan
   content.

Treat a logged gate and cross-model agreement as recommendations. The user still decides whether
to fix, defer, merge, or ship.
