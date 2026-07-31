---
name: make-pdf
description: |
  Turn Markdown into a publication-quality PDF with intentional layout, optional cover and TOC, accessible tagging, bookmarks, page numbers, and watermarks. Use for requests to make, export, render, or format Markdown as PDF.
model: Codex-opus-4-6
effort: medium
---

# make-pdf

## Shared preamble

If it has not been loaded this session, set `SKILL_NAME=make-pdf`, read
`~/.claude/skills/_shared/preamble.md`, execute its per-skill bash block, and follow its
directives.

## Resolve the renderer

Resolve the executable once before using this skill:

```bash
make_pdf_repo_root=$(git rev-parse --show-toplevel 2>/dev/null || true)
make_pdf_command=""
[ -n "$MAKE_PDF_BIN" ] && [ -x "$MAKE_PDF_BIN" ] && make_pdf_command="$MAKE_PDF_BIN"
[ -z "$make_pdf_command" ] && [ -n "$make_pdf_repo_root" ] && \
  [ -x "$make_pdf_repo_root/.skillshare/runtime/gstack/make-pdf/dist/pdf" ] && \
  make_pdf_command="$make_pdf_repo_root/.skillshare/runtime/gstack/make-pdf/dist/pdf"
[ -z "$make_pdf_command" ] && \
  [ -x "$HOME/.skillshare/runtime/gstack/make-pdf/dist/pdf" ] && \
  make_pdf_command="$HOME/.skillshare/runtime/gstack/make-pdf/dist/pdf"

if [ -z "$make_pdf_command" ]; then
  echo "MAKE_PDF_NOT_AVAILABLE"
else
  export MAKE_PDF_COMMAND="$make_pdf_command"
  echo "MAKE_PDF_READY: $MAKE_PDF_COMMAND"
fi
```

If unavailable, stop and tell the user to run `./setup` in
`~/.skillshare/runtime/gstack/`, then retry. Do not silently substitute another renderer.

## Render workflow

1. Read the source and formatting request. Confirm the input is a regular Markdown file; preserve
   its content unless editing was also requested.
2. Choose the output and layout. User choices win; otherwise keep defaults and add only options
   that benefit this document.
3. Render, capture the output path from stdout, and check the exit status.
4. Verify content and appearance. Adjust the Markdown or options as appropriate and repeat until
   the PDF is ready to share.

The primary interface is:

```text
$MAKE_PDF_COMMAND generate <input.md> [output.pdf] [options]
```

Use `preview <input.md> [options]` when HTML iteration will save time. Run `$MAKE_PDF_COMMAND` with
no arguments for its summarized interface.

### Layout judgment

Defaults are Letter paper, 1-inch margins, page numbers, accessible tagging, bookmarks, H1 chapter
breaks, and a `CONFIDENTIAL` footer. Keep them only when they suit the document.

- Add `--cover` for a distinct title page and set supplied `--title`, `--author`, and `--date`.
  Fix metadata values when reproducibility matters.
- Add `--toc` when a substantial, well-headed document benefits from navigation.
- Use `--no-chapter-breaks` when multiple H1 headings should flow continuously.
- Use `--no-confidential` for public or brand-free documents. Add a watermark only when requested
  or appropriate to the document's status.
- Adjust size and margins for locale and content while preserving readability and print safety.
- Network access is off by default. Before `--allow-network`, inspect image URLs and confirm those
  remote assets belong in the output. Keeping it off improves privacy and reproducibility.

With no output argument, the renderer writes `/tmp/<input-stem>.pdf`. For a deliverable, prefer an
explicit, quoted `.pdf` path. Never overwrite the source; do not replace an existing PDF unless
that intent is clear.

## Verification

Treat generation and verification as one task.

- Confirm the PDF exists, is non-empty, opens, and has plausible pages and metadata.
- With `pdftotext` when available, check the title, representative body and ending, plus lists,
  tables, links, and code. Look for missing, duplicated, truncated, or fragmented text.
- Rasterize and inspect every page of a short document. For a long one, inspect its boundaries,
  cover and TOC, section transitions, and dense or unusual pages; expand if defects appear.
- Look for clipping, overlap, blank pages, bad breaks, orphaned headings, unreadable content, and
  header, footer, watermark, or page-number collisions.
- Verify links, TOC, outlines, tagging, and exact metadata directly when they matter.

For deterministic output, use unchanged source, explicit options, fixed metadata, and no network
unless required. Do not hand-edit the PDF.

## Failures

Success writes only the output path to stdout; progress and errors go to stderr. Exit codes are
`0` success, `1` bad arguments, `2` render error, `3` Paged.js timeout, and `4` browse unavailable.

Read stderr first. Run `$MAKE_PDF_COMMAND setup` for browser, Chromium, or text-extraction failures.
For a TOC timeout, check headings and remove the TOC only if optional. External images require
reviewed network access. On Linux, missing Helvetica/Arial metrics calls for `fonts-liberation`.
Custom footer and page-number footer are mutually exclusive.

After recovery, reverify. If rendering remains unavailable, report the exact failure and leave the
source untouched.

## Completion

Return the final PDF path, summarize consequential layout choices, and state what content and
visual checks passed. Mention any intentionally omitted feature or unresolved limitation.
