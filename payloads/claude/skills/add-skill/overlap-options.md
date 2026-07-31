# Overlap resolution options

Use this file when an existing skill shares retrieval intent, workflow ownership, or implementation with the proposed skill. Similar vocabulary alone is not a conflict.

| Resolution | Use when | Result |
|---|---|---|
| **Compose** | Workflows naturally chain or share a maintained implementation | Keep focused entry points and delegate through absolute file references. Move a subsumed implementation to `~/.skillshare/runtime/lib/<name>/` only if the user wants one public entry point. |
| **Replace** | The proposal fully obsoletes the existing skill | Archive the old skill under `~/.skillshare/runtime/lib/_archived/<name>/`. |
| **Disambiguate** | Both skills are valid but retrieve on the same intent | Tighten their descriptions around the actual decision boundary before adding the new one. |
| **Keep variants** | The domain overlaps but triggers or outcomes are distinct | Keep both and add concise cross-links only where they help discovery. |
| **Reuse** | The existing skill already satisfies the request | Improve its retrieval wording if needed; do not create a duplicate. |

Ask the user before any resolution that moves, archives, replaces, or changes the public semantics of an existing skill. You may fix harmless wording or references directly when intent is already clear.

Moving a skill from `~/.claude/skills/<name>/` to `~/.skillshare/runtime/lib/<name>/` removes it from indexing while keeping it available for composition. Verify all absolute references after a move.
