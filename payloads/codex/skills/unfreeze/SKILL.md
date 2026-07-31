---
name: unfreeze
version: 0.1.0
description: Clear the active /freeze or /guard edit boundary without disabling their session hooks. (gstack)
triggers:
  - unfreeze edits
  - unlock all directories
  - remove edit restrictions
allowed-tools:
  - Bash
  - Read
sensitive: true
---
<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->

# /unfreeze — Clear the Edit Boundary

Remove only the persisted edit boundary, then verify that it is gone. Do not
remove the state directory or any hooks.

## Clear and verify

```bash
eval "$(~/.skillshare/runtime/gstack/bin/gstack-paths)"
STATE_DIR="${GSTACK_STATE_ROOT:-}"
if [ -z "$STATE_DIR" ] || [ "${STATE_DIR#/}" = "$STATE_DIR" ]; then
  echo "Unfreeze failed: GSTACK_STATE_ROOT is missing or not absolute." >&2
  false
else
  FREEZE_FILE="${STATE_DIR%/}/freeze-dir.txt"
  if [ ! -e "$FREEZE_FILE" ] && [ ! -L "$FREEZE_FILE" ]; then
    echo "No freeze boundary was set. Edits are already unrestricted."
  elif [ ! -f "$FREEZE_FILE" ]; then
    echo "Unfreeze failed: $FREEZE_FILE is not a regular file." >&2
    false
  elif PREV=$(cat -- "$FREEZE_FILE") &&
       rm -f -- "$FREEZE_FILE" &&
       [ ! -e "$FREEZE_FILE" ] && [ ! -L "$FREEZE_FILE" ]; then
    echo "Freeze boundary cleared (was: $PREV). Edits are now allowed everywhere."
  else
    echo "Unfreeze failed: could not clear and verify $FREEZE_FILE; the previous scope may still apply." >&2
    false
  fi
fi
```

Report the outcome. After a failure, do not edit outside the previous scope.

This disables only the edit boundary used by `/freeze` and `/guard`. Their hooks
remain registered for the session; the freeze hook permits all edits while the
state file is absent, and `/guard` continues to warn about destructive Bash
commands. Run `/freeze` or `/guard` again to restore an edit boundary.
