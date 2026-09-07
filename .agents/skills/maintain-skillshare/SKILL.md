---
name: maintain-skillshare
description: Maintain Skillshare's portable skill catalog, installer, payloads, and provenance while preventing project-specific or machine-specific notes from becoming global installs.
---

# Maintain Skillshare

Treat the catalog, installer lists, payload trees, tests, and documentation as one interface.

Before adding a skill, require all of the following:

- It changes agent decisions with reusable, non-obvious guidance.
- Its trigger is distinct from the core `investigate`, `review`, or `security` workflows.
- It applies across repositories. Put repo-specific guidance in that repository's
  `.agents/skills/` directory instead.
- It contains no private paths, credentials, bundled mutable state, or assumptions about one
  machine. Replace absolute paths with portable placeholders only when the workflow itself remains
  useful.

For a catalog change, update `manifest.json`, `install.sh`, both agent payload trees where supported,
README examples, and tests together. Keep third-party sources revision-pinned with checksums and
attribution. Run `python3 -m unittest discover -s tests -v` and the pre-commit hook before committing.

When removing an installed skill, inspect every discovery scope rather than deleting one visible
entry. Codex may discover the canonical user copy under `~/.agents/skills` while
`~/.codex/skills` contains only a compatibility symlink to it. Archive or remove the canonical copy
and any legacy links, then verify the name is absent from all user-scope roots. Moving only the
symlink does not uninstall the skill.

Do not publish a narrow incident note merely because it was expensive to discover. First check
whether its invariant already belongs in an existing core skill or in project documentation/tests.
