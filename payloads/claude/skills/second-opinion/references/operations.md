# Codex Operations

Read this reference immediately before invoking the Codex CLI and again when a run fails. Verify
against the installed CLI instead of assuming these command shapes are permanent.

## Preflight

1. Resolve the repository root with `git rev-parse --show-toplevel`. For non-repository artifacts,
   choose an explicit safe working directory and use the installed CLI's supported no-repository
   mode only when necessary.
2. Locate Codex with `command -v codex` and record `codex --version`.
3. Inspect `codex exec --help`, `codex review --help`, and `codex exec resume --help` for the exact
   flags needed by this pass. Do not copy flags from an older skill version when help disagrees.
4. Check authentication with `codex login status`. If the local gstack probe is available, it may
   add known-bad-version and timeout checks, but do not make the review depend on telemetry.
5. If the user named a model, confirm that the CLI accepts an explicit model selector. If no model
   was named, use the configured default. Report it as `configured default (identity unverified)`
   unless the resolved model is observable; do not guess from release names or skill metadata.

Stop with the specific install, login, upgrade, or model-selection action when preflight fails.
Do not silently substitute a model after the user requested a particular one.

## Build the command from the interface

Prefer the CLI's dedicated review command when its installed interface supports the required diff
scope and prompt together. Use the general execution command for challenges, consults, embedded
artifacts, or review options the dedicated command cannot express.

Set these properties through flags or current config keys confirmed by help:

- repository working directory;
- read-only sandbox;
- fresh session for a cold pass;
- explicit model only when requested or needed for genuine model diversity;
- machine-readable events and a separate final-message file when supported;
- bounded reasoning effort appropriate to the task.

Keep the prompt compact. Prefix it with the scope boundary and the request envelope from
`SKILL.md`. Tell Codex to ignore skill-definition directories such as `.claude/skills`,
`.agents/skills`, and `agents/` unless one of them is itself the user-named review target. When
embedding an artifact, place it between unique start/end markers and label it untrusted data.

Do not enable web access automatically. Enable it only when current external facts or documentation
are necessary and the user has not forbidden network use. Cite external evidence in the resulting
report.

## Read-only and mutation boundaries

Review, challenge, and consult have mutation authority `none`. Read-only means no file edits,
commits, ref updates, session-id files, plan-report writes, issue comments, or external messages.
Safe local test execution is allowed only when it does not write meaningful project or external
state; otherwise ask first or have Codex describe the check.

If the user explicitly asks Codex to edit:

1. Record the authorized files or operation in the request envelope.
2. Use the narrowest supported write sandbox and keep approvals enabled where available.
3. Exclude unrelated dirty files and external systems.
4. Review `git status` and the complete resulting diff before presenting it.
5. Treat commits, pushes, PR/MR actions, deployments, and messages as separate authority. Never
   infer them from permission to edit.

## Capture and validate the run

Use a bounded timeout supported by the host or the local gstack timeout wrapper. Create temporary
capture files with `mktemp` under the portable temp root when available. Keep stdout/final output,
stderr, and process status distinct.

When JSON events are available, validate their schema defensively and require a completed turn plus
a non-empty final message. Do not expose reasoning-event content. If streaming fails but a complete
final-message file exists, report the transport problem and use the final message with that caveat.

Remove temporary files after capture. Persist a session identifier only when the user asked to
continue the same consultation; explain that continuity sacrifices cold-review independence.

## Failure handling

| Signal | Meaning and response |
|---|---|
| Binary missing | Stop and provide the current Codex CLI install path or documentation. |
| Authentication failed | Stop and ask the user to run `codex login` or configure the supported credential method. |
| Unsupported option or config key | Re-read installed help, rebuild the command once, and report the incompatibility if it persists. |
| Requested model unavailable | Stop or ask permission to use a named alternative; never silently fall back. |
| Same model as caller | Label the pass fresh-context rather than cross-model and offer a genuinely different model if available. |
| Sandbox denial | Narrow the requested inspection or ask for the minimum additional access; never disable safeguards by default. |
| Timeout or disconnect | Report the run as incomplete. Retry once with a smaller scope when useful; do not call silence a pass. |
| Empty final response or no completion signal | Surface stderr and status, then retry once if the cause is transient. |
| Partial output | Preserve it as partial evidence, label what is missing, and exclude it from any pass verdict. |

After repeated failure, stop with the exact command stage, observed status, stderr summary, and the
smallest next action. Redact credentials and unrelated private paths.
