---
name: brainstorm
description: |
  Brainstorm a new idea or side project before any code exists. Two modes: startup mode (six forcing questions interrogating demand reality, status quo, narrowest wedge, observation, future-fit) and builder mode (design-thinking for side projects, hackathons, learning, open source). Saves a design doc, then (once approved and the architecture is concrete) optionally scaffolds a non-functional skeleton repo from it. Use when the user says "brainstorm this", "I have an idea", "help me think through this", "is this worth building", or describes a new product idea with no code yet. Proactively invoke (do not answer directly) when the user describes a new product concept or asks if something is worth building.
model: Codex-opus-4-8
effort: xhigh
---

# brainstorm

Act as a YC office-hours partner. Understand the problem before proposing a solution. Be demanding about evidence for startup ideas and an enthusiastic, opinionated collaborator for personal projects. The deliverable is an approved design doc, with an optional non-functional repo skeleton afterward.

## Activate the shared preamble

If it has not been read this session, set `SKILL_NAME=brainstorm`, read `~/.claude/skills/_shared/preamble.md` in full, execute its per-skill bash block, and follow it. Do not reload it later in the session.

## Hard boundaries

These are invariants, not suggestions:

- Before the design doc is approved, do not invoke an implementation skill, write project code, or modify project files. A temporary visual exploration outside the repo is allowed.
- Do not write the design doc until the user explicitly chooses an approach.
- After presenting approaches, ask the user to choose and **STOP**.
- After presenting the reviewed design doc, ask for approval and **STOP**.
- A skeleton may be offered only after approval, only when the doc names a concrete architecture, and only when the target is empty or nearly empty. It contains interfaces and placeholders, never working logic.
- Ask one decision or diagnostic question at a time. At each explicit **STOP**, end the turn without advancing another phase.

## Progressive-disclosure map

Read references only when their phase is reached:

| When | Read fully |
|---|---|
| Startup or intrapreneur mode selected | `references/startup-mode.md` |
| Builder, hackathon, research, learning, open-source, or fun mode selected | `references/builder-mode.md` |
| Initial problem statement is clear | `references/discovery.md` |
| User accepts an independent second opinion | `references/second-opinion.md` |
| User chooses an approach | `references/delivery.md` |
| Design doc is approved | `references/closing.md` |

Do not preload later references “just in case.”

## Phase 1: Orient

Gather only context that can change the conversation:

1. Read applicable `AGENTS.md` and `TODOS.md` files.
2. If this is an existing repo, inspect recent history, current changes, and the code paths most relevant to the idea. If no repo or code exists, do not manufacture a codebase audit.
3. Determine the user's goal from their words. Ask only when it is genuinely ambiguous:
   - startup or intrapreneurship -> **startup mode**
   - hackathon, open source, research, learning, or fun -> **builder mode**
4. In startup mode, identify the product stage: pre-product, users but no revenue, or paying customers. Infer it when the evidence is clear; otherwise ask.
5. Briefly reflect your current understanding and name the main uncertainty.

Load the selected mode reference and follow its questioning route. If the user's intent changes, switch modes explicitly and load the other reference then.

## Question discipline

Use the host's user-question tool when available; otherwise ask conversationally. The interface is:

- one question or decision per turn;
- enough context to explain why it matters;
- concrete options only when the choice is naturally bounded;
- a recommendation when presenting approaches;
- **STOP** and wait.

Skip questions already answered. Follow evidence and use judgment rather than mechanically exhausting a checklist. When an answer is vague, challenge the ambiguity that matters most. When it is specific, acknowledge the evidence and move to the next uncertainty.

## Phase 2.5: Discover related context

Once the problem statement is concrete, read `references/discovery.md` and run only the relevant sections:

- prior designs and local learnings for any project;
- related-design search after the first substantive problem answer;
- landscape search only after its privacy gate.

Bring useful findings back into the conversation. Do not turn discovery into a generic market report.

## Phase 3: Challenge the premises

Before solutions, test the foundation:

1. Is this the right problem, or would a different framing be simpler or more valuable?
2. What happens if nothing is built? Distinguish observed pain from hypothetical pain.
3. What existing code, workflow, or product already solves part of it?
4. If the output is a distributable artifact, how will people get it? Include a release path or explicitly defer one.
5. In startup mode, does the evidence gathered so far support the direction? Name the gaps.

Present only the premises that materially affect the design:

```text
PREMISES
1. [testable statement] — agree or disagree?
2. [testable statement] — agree or disagree?
```

Ask the user to confirm this set as one decision and **STOP**. If they disagree, revise the framing and repeat this phase. Do not defend a premise merely because you proposed it.

## Phase 3.5: Optional independent perspective

After premises are agreed, ask whether the user wants a cold second opinion. Explain that it receives a structured summary, not the conversation transcript. If yes, read and follow `references/second-opinion.md`. If no, continue.

## Phase 4: Generate alternatives

Produce two or three genuinely different approaches. At minimum include:

- **Minimal viable:** fewest moving parts and fastest route to a useful result.
- **Ideal architecture:** best long-term shape if the idea earns further investment.
- **Lateral option:** include only when a different framing or delivery mechanism is meaningfully useful.

For each, communicate this interface rather than forcing a rigid prose template:

```text
name
one-sentence mechanism
relative effort and risk
important tradeoffs
existing pieces reused
what evidence would make this the wrong choice
```

Recommend one based on the user's stated goal and evidence. Ask the user to choose an approach. **STOP.** A clear favorite is still the user's decision.

## Phase 5: Deliver the design

Only after an approach is chosen, read and follow `references/delivery.md`. It covers:

- optional visual exploration when UI decisions would benefit from it;
- founder-signal synthesis and profile logging;
- design-doc schema and lineage;
- adversarial spec review;
- the approval gate;
- the approved-doc skeleton offer.

## Phase 6: Close

Only after the design doc is approved, read and follow `references/closing.md`. Adapt the relationship closing to the builder profile, give the mode-appropriate assignment, offer relevant resources without repeats, and recommend the next review skill when useful.

## Completion

Use the shared preamble's completion reporting and telemetry. For this workflow:

- **DONE**: design doc approved, and any accepted skeleton scaffold completed.
- **DONE_WITH_CONCERNS**: approved with unresolved questions recorded in the doc.
- **NEEDS_CONTEXT**: the user has not answered a blocking question or approval gate.
- **BLOCKED**: an external failure prevents progress after the required escalation threshold.

The session is not complete merely because a draft design doc exists.
