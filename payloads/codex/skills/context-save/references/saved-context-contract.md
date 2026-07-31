# Saved-Context Contract

Read the relevant section before saving or listing. This file is the
compatibility boundary shared with `/context-restore`.

## Save contract

### Storage and filename

Resolve the project and state roots with the installed gstack helpers:

```bash
eval "$(~/.skillshare/runtime/gstack/bin/gstack-slug 2>/dev/null)"
eval "$(~/.skillshare/runtime/gstack/bin/gstack-paths)"
CHECKPOINT_DIR="$GSTACK_STATE_ROOT/projects/$SLUG/checkpoints"
mkdir -p "$CHECKPOINT_DIR"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)

# Supply the raw title through TITLE_RAW; never splice it into shell syntax.
RAW="${TITLE_RAW:-untitled}"
TITLE_SLUG=$(
  printf '%s' "$RAW" |
    tr '[:upper:]' '[:lower:]' |
    tr -s ' \t' '-' |
    tr -cd 'a-z0-9.-' |
    cut -c1-60
)
TITLE_SLUG="${TITLE_SLUG:-untitled}"

FILE="$CHECKPOINT_DIR/${TIMESTAMP}-${TITLE_SLUG}.md"
if [ -e "$FILE" ]; then
  SUFFIX=$(LC_ALL=C tr -dc 'a-z0-9' < /dev/urandom 2>/dev/null | head -c 4 || printf '%04x' "$$")
  FILE="$CHECKPOINT_DIR/${TIMESTAMP}-${TITLE_SLUG}-${SUFFIX}.md"
fi

echo "CHECKPOINT_DIR=$CHECKPOINT_DIR"
echo "TIMESTAMP=$TIMESTAMP"
echo "FILE=$FILE"
```

Do not continue unless `SLUG`, `GSTACK_STATE_ROOT`, and `FILE` are non-empty.
The legacy directory name is `checkpoints/`, not `contexts/`; changing it would
make existing saves undiscoverable. Use the exact printed `FILE` path. A save is
append-only: if that path exists, select a new collision suffix rather than
overwriting it.

### File format

Write this Markdown shape. Preserve field names and heading text because
`/context-restore` consumes them.

```markdown
---
status: in-progress
branch: {current branch name}
timestamp: {ISO-8601 timestamp with UTC offset}
session_duration_s: {integer seconds; omit this line when unknown}
files_modified:
  - path/to/file1
  - path/to/file2
---

## Working on: {title}

### Summary

{1-3 sentences describing the goal and current progress}

### Decisions Made

{Bulleted decisions with useful reasoning, or `- None recorded.`}

### Remaining Work

{Numbered next steps in priority order, or `1. No remaining work recorded.`}

### Notes

{Blockers, gotchas, open questions, and failed approaches worth retaining, or
`None.`}
```

Derive `files_modified` from the staged and unstaged modified paths in
`git status --short`, relative to the repository root. Represent an empty set as
`files_modified: []`. Keep the title human-readable in the heading; sanitize
only the filename. If Git cannot identify a branch, use `unknown` rather than
omitting `branch`.

Compute duration from `_TEL_START` when available; otherwise use a reliable host
session start time. Omit `session_duration_s` when neither is known. Do not guess.

### Success response

Only after read-back verification, report:

```text
CONTEXT SAVED
════════════════════════════════════════
Title:    {title}
Branch:   {branch}
File:     {exact path written}
Modified: {N} files
Duration: {duration or "unknown"}
════════════════════════════════════════

Restore later with /context-restore.
```

## List contract

Resolve the same directory without creating or changing it:

```bash
eval "$(~/.skillshare/runtime/gstack/bin/gstack-slug 2>/dev/null)"
eval "$(~/.skillshare/runtime/gstack/bin/gstack-paths)"
CHECKPOINT_DIR="$GSTACK_STATE_ROOT/projects/$SLUG/checkpoints"
if [ -d "$CHECKPOINT_DIR" ]; then
  echo "CHECKPOINT_DIR=$CHECKPOINT_DIR"
  find "$CHECKPOINT_DIR" -maxdepth 1 -name "*.md" -type f 2>/dev/null | sort -r
else
  echo "NO_CHECKPOINTS"
fi
```

The descending `YYYYMMDD-HHMMSS` filename prefix is the canonical order; do not
use filesystem modification time. By default, retain only files whose
frontmatter `branch` equals the current branch. With `--all`, retain every
branch. Extract `status`, `branch`, and `timestamp` from frontmatter and the
title from the filename after the timestamp prefix.

Display the retained rows in this field order:

- current branch: `#`, `Date`, `Title`, `Status`
- `--all`: `#`, `Date`, `Title`, `Branch`, `Status`

Use the heading `SAVED CONTEXTS ({branch} branch)` or
`SAVED CONTEXTS (all branches)`. If no rows remain, say:
`No saved contexts yet. Run /context-save to save your current working state.`
