---
name: guard
version: 0.1.0
description: Combine overridable destructive-command warnings with a blocking directory edit boundary. (gstack)
triggers:
  - full safety mode
  - guard against mistakes
  - maximum safety
allowed-tools:
  - Bash
  - Read
  - AskUserQuestion
hooks:
  PreToolUse:
    - matcher: "Bash"
      hooks:
        - type: command
          command: "bash \"$HOME/.skillshare/runtime/gstack/careful/bin/check-careful.sh\""
          statusMessage: "Checking for destructive commands..."
    - matcher: "Edit"
      hooks:
        - type: command
          command: "bash ${CLAUDE_SKILL_DIR}/../freeze/bin/check-freeze.sh"
          statusMessage: "Checking freeze boundary..."
    - matcher: "Write"
      hooks:
        - type: command
          command: "bash ${CLAUDE_SKILL_DIR}/../freeze/bin/check-freeze.sh"
          statusMessage: "Checking freeze boundary..."
---
<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->


## When to invoke this skill

Use for production or live-system work, or when asked for "guard mode",
"full safety", "lock it down", or "maximum safety".

# /guard — Full safety mode

Destructive Bash commands require user approval. Edit and Write outside the chosen
directory are denied. Only the warnings are overridable.

## Activate

Check the destructive-command hook target first:

```bash
[ -x "$HOME/.skillshare/runtime/gstack/careful/bin/check-careful.sh" ] && echo "CAREFUL_HOOK: ok" || echo "CAREFUL_HOOK: missing"
```

If it prints `CAREFUL_HOOK: missing`, tell the user that destructive-command warnings are off until the Skillshare runtime is installed (`./install.sh --groups safety`), then continue with edit-boundary enforcement only. These hooks are Claude Code skill hooks; a host that ignores skill `hooks:` frontmatter gets no enforcement, so say so instead of claiming protection.

1. Ask with free-text AskUserQuestion, not multiple choice:

   "Guard mode: which directory should edits be restricted to? Destructive
   command warnings are always on. Files outside the chosen path will be blocked
   from editing."

2. Resolve the path:
```bash
FREEZE_DIR=$(cd "<user-provided-path>" 2>/dev/null && pwd)
echo "$FREEZE_DIR"
```

If this fails or is empty, ask for an existing directory; do not persist it.

3. Add the trailing slash and write the freeze state:
```bash
FREEZE_DIR="${FREEZE_DIR%/}/"
eval "$(~/.skillshare/runtime/gstack/bin/gstack-paths)"
STATE_DIR="$GSTACK_STATE_ROOT"
mkdir -p "$STATE_DIR"
echo "$FREEZE_DIR" > "$STATE_DIR/freeze-dir.txt"
echo "Freeze boundary set: $FREEZE_DIR"
```

4. Confirm that guard mode is active:

- Destructive commands warn before execution and run only if the user approves.
- Edit and Write are allowed only under `<path>/`; attempts elsewhere are denied.
- `/unfreeze` removes the edit boundary. Ending the session deactivates all hooks.

## Scope and persistence

- Hooks require the installed Skillshare runtime (`careful`) and the sibling `/freeze` skill.
- The state file persists for the session and is read before every Edit or Write.
- The boundary covers Edit and Write, not Bash, and is not a security boundary.
- See `/careful` for command patterns and exceptions; see `/freeze` for boundary
  enforcement.
