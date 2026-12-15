# Third-party notices

This repository contains a detached, modified subset of [gstack](https://github.com/garrytan/gstack), originally created by Garry Tan and licensed under the MIT License. The fork has been reorganized, made portable, disconnected from upstream update and telemetry services, and combined with original workflow changes. The upstream license is preserved in `third_party/GSTACK_LICENSE`.

`payloads/*/skills/claudeception/` contains a modified copy of [Claudeception](https://github.com/blader/Claudeception) at commit `62dbb91d1183a866b5cf40079265c825b2695843`, licensed under the MIT License. Its license is preserved in that directory's `LICENSE`. Skillshare's changes make automatic extraction conservative (explicit verification, reuse, specificity, and distinctness gates; a lightest-destination order of tests, project docs, repo skills, then user skills; at most one automatic extraction), rewrite the activator hook to match, and rename the bundled examples from `SKILL.md` to `example.md` so they are not indexed as skills.

`payloads/*/skills/agent-wire/` is an original skill, written from scratch for use with [Agent Wire](https://github.com/kevinmanase/agent-wire) (AGPL-3.0, by Kevin Manase and contributors). It contains none of Agent Wire's code or text. The Agent Wire program is not bundled and must be installed separately.

The installer can optionally download this unmodified project directly from its maintainer over HTTPS. Its source is not republished in this repository:

- [VibeSec Skill](https://github.com/BehiSecc/VibeSec-Skill), pinned to commit `0590993b35ad51961f65a4d01cf1196dfead05bb` and licensed under Apache-2.0.

Names and links are provided for attribution. This repository is independently maintained and does not imply endorsement by the upstream authors.
