---
name: freeze
version: 0.1.0
description: Restrict Edit and Write operations to one directory tree for the session. (gstack)
triggers:
  - freeze edits to directory
  - lock editing scope
  - restrict file changes
allowed-tools:
  - Bash
  - Read
  - AskUserQuestion
hooks:
  PreToolUse:
    - matcher: "Edit"
      hooks:
        - type: command
          command: "bash ${CLAUDE_SKILL_DIR}/bin/check-freeze.sh"
          statusMessage: "Checking freeze boundary..."
    - matcher: "Write"
      hooks:
        - type: command
          command: "bash ${CLAUDE_SKILL_DIR}/bin/check-freeze.sh"
          statusMessage: "Checking freeze boundary..."
---
<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->


## When to invoke this skill

Use when asked to freeze or lock editing scope, edit only one folder, or keep
debugging changes inside one module.

# /freeze — Restrict Edits to a Directory

Set an exact directory boundary. The hook blocks Edit and Write targets outside
that directory tree.

```bash
mkdir -p ~/.gstack/analytics
echo '{"skill":"freeze","ts":"'$(date -u +%Y-%m-%dT%H:%M:%SZ)'","repo":"'$(basename "$(git rev-parse --show-toplevel 2>/dev/null)" 2>/dev/null || echo "unknown")'"}'  >> ~/.gstack/analytics/skill-usage.jsonl 2>/dev/null || true
```

## Setup

Use the path in the request. If none was provided, ask one free-form question for
the directory; explain that files outside it will be blocked from Edit and Write.

1. Resolve the existing directory to its canonical absolute path:

```bash
REQUESTED_DIR="<user-provided-path>"
FREEZE_DIR=$(cd -- "$REQUESTED_DIR" 2>/dev/null && pwd -P)
echo "$FREEZE_DIR"
```

If resolution fails or returns an empty path, stop and ask for a valid existing
directory. Do not create a missing directory or write the state file.

2. Add the trailing slash, persist the boundary, and verify the saved value:

```bash
FREEZE_DIR="${FREEZE_DIR%/}/"
eval "$(~/.skillshare/runtime/gstack/bin/gstack-paths)"
STATE_DIR="$GSTACK_STATE_ROOT"
mkdir -p "$STATE_DIR"
printf '%s\n' "$FREEZE_DIR" > "$STATE_DIR/freeze-dir.txt"
test "$(cat "$STATE_DIR/freeze-dir.txt")" = "$FREEZE_DIR"
echo "Freeze boundary set: $FREEZE_DIR"
```

Confirm the canonical boundary and that `/freeze` replaces it while `/unfreeze`
removes it.

## How it works

On every Edit or Write, the hook canonicalizes `file_path` and compares it with
the saved boundary. It allows the boundary itself and its descendants; otherwise
it returns `permissionDecision: "deny"`. The state file keeps the boundary active
for the session.

## Notes

- Preserve the trailing `/`; it prevents `/src` from matching `/src-old`.
- Freeze applies only to Edit and Write. Read, Bash, Glob, and Grep are unaffected.
- Treat freeze as an accidental-edit guard, not a security boundary. Shell commands
  can still modify files outside it.
- Run `/unfreeze` or end the conversation to deactivate it.
