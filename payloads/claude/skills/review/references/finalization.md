# Finalization and Reporting

Read this after the first review pass. It is a verification gate for candidate findings and the
report interface, not another source of issue ideas.

## Challenge each candidate

For every candidate finding:

1. Re-read the complete relevant code path and the motivating lines.
2. Search for validation, authorization, constraints, cleanup, retries, tests, or framework behavior
   that may already close the path.
3. Check whether the issue is introduced or materially exposed by the review range.
4. State the smallest inputs and state needed to reproduce the failure.
5. Separate observed facts from assumptions about deployment, scale, data, or consumers.
6. Verify that the recommendation fits the repository's versions and does not break another
   invariant.

Discard candidates that are stylistic preference, harmless redundancy, code already fixed in the
range, unsupported edge cases, speculative framework behavior, or performance claims without a
growth path. Do not lower the evidence bar because a specialist or second model proposed the issue.

## Deduplicate by failure mode

Merge reports that share the same root cause and consequence, even when several lines exhibit it.
Keep separate findings when fixes, owners, or impacts differ. Preserve the strongest evidence and
mention the affected locations without repeating the full explanation.

Independent agreement is useful prioritization metadata. It does not increase confidence when every
reviewer relied on the same unverified assumption.

## Priority

Assign priority from demonstrated impact and reach:

- **P0**: Active or imminent catastrophic harm such as broad compromise, unrecoverable corruption,
  or uncontrolled financial impact. Landing must stop.
- **P1**: A likely correctness, security, data, payment, or availability failure with substantial
  impact. Resolve before landing.
- **P2**: A real defect or meaningful coverage or operability gap with bounded impact. Fix soon;
  whether it blocks landing depends on context.
- **P3**: A concrete low-impact problem worth tracking. Keep these sparse and separate from style.

Severity is not confidence. A high-impact hypothesis with weak evidence remains weak; surface it as
an explicit open question when the user needs to resolve it, not as a confirmed P0 or P1.

## Confidence

Use confidence to express evidentiary strength:

- **High**: The complete path and consequence are established by code, schema, tests, or a
  reproduction.
- **Medium**: The path is well supported but one environmental fact or consumer behavior is not
  locally verifiable.
- **Low**: A plausible concern that lacks enough evidence for the findings list.

Only high- and medium-confidence defects belong in the main findings. Put a low-confidence item in
open questions only when resolving it materially affects landing risk; otherwise omit it.

## Finding interface

Each finding must contain:

```text
[priority] path:line - concise failure title
Failure path: triggering input/state and the violated invariant
Evidence: exact code and supporting source locations
Impact: concrete consequence and affected surface
Recommendation: smallest viable direction
Verification: focused test, check, or reproduction
Confidence: High|Medium, with the unresolved dependency if Medium
```

Keep code quotations short and within applicable quotation limits. Link or cite multiple locations
when the defect depends on an interaction. Do not hide the causal chain behind a category label.

## Report interface

Lead with findings ordered by priority, then confidence and blast radius. State the count by
priority. After findings, include only the sections that add information:

- **Scope and intent**: base and head, worktree inclusion, intent mismatch, or unverified external
  requirements.
- **Verification**: commands or inspections run and their outcomes, including relevant failures.
- **Independent review**: which independent passes ran, corroborated findings, and unique claims
  that survived primary verification.
- **Residual risk or open questions**: material surfaces that could not be inspected and exactly
  what would resolve them.

If there are no confirmed findings, say so directly. Still report the review boundary, meaningful
verification performed, and material residual risk. Do not imply that absence of findings proves
the change correct.

## Authorization boundary

The review ends with the report. Do not apply recommendations, generate patches, alter tests, post
comments, write review logs, or update external systems unless the user separately authorizes those
actions. If the user asks for fixes after the report, treat that as a new change task and verify the
result against the original finding.
