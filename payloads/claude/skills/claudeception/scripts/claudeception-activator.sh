#!/bin/bash

# Claudeception Auto-Activation Hook
# This hook asks for conservative post-task knowledge triage without loading
# claudeception unless a candidate has already cleared the quality gate.
#
# Installation:
#   1. Copy this script to ~/.claude/hooks/
#   2. Make it executable: chmod +x ~/.claude/hooks/claudeception-activator.sh
#   3. Add to ~/.claude/settings.json (see README for details)

cat << 'EOF'
POST-TASK KNOWLEDGE TRIAGE

After completing substantive work, briefly assess whether it produced a concrete lesson worth
preserving. A short discovery can qualify and a long task can produce nothing. Do not load or invoke
claudeception solely because the task involved debugging, research, or trial and error.

Invoke claudeception only when one concrete candidate passes ALL of these gates:

1. VERIFIED: The session proved the cause and resolution with a test or direct evidence.
2. NON-OBVIOUS: The lesson is not readily available in current docs and is more than ordinary
   engineering judgment.
3. REUSABLE: It is likely to materially help with a future similar task.
4. DISTINCT: It is not already captured by tests, project docs, AGENTS.md, or an existing skill.
5. SPECIFIC: It has recognizable trigger conditions and an actionable resolution.

Choose the lightest destination before invoking:

- Repo-specific fact, convention, or architecture: update project docs or AGENTS.md.
- Repo-specific behavior that should remain enforced: add or improve a test.
- Recurring conditional workflow within one repo: consider a project-local .agents/skills skill.
- Broadly reusable workflow or technique: consider a user-level skill.

If a candidate passes every gate, invoke claudeception with it already identified. Otherwise
continue without extraction. Prefer updating or consolidating over creating a new skill, and keep
automatic extraction to the single strongest candidate.
EOF
