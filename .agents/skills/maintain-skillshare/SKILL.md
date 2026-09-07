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

Do not publish a narrow incident note merely because it was expensive to discover. First check
whether its invariant already belongs in an existing core skill or in project documentation/tests.
