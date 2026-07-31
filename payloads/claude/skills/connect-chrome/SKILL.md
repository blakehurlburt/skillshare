---
name: connect-chrome
description: Launch, reconnect, or focus the visible GStack Browser and pair its gstack browse side panel. Use when the user asks to connect Chrome, open or show the browser, launch visible Chromium, open the gstack side panel, or control a browser they can watch.
---

# Connect Chrome

Pair gstack's browser controller with a visible Chromium window and its side panel. This is an isolated GStack Browser profile, not the user's regular Chrome profile.

## Boundaries

- Do not attach to, modify, or close the user's regular Chrome. Do not import its cookies, passwords, or profile unless the user separately requests and approves that action.
- Treat a healthy existing gstack browser as user state: reuse or focus it. Do not kill it, clear its profile locks, or replace its session without approval.
- Keep the control channel local. The expected browser URL and extension connection use `127.0.0.1` on port `34567`; report unexpected hosts or ports before changing anything.
- Ask before running the one-time gstack setup because it builds binaries and may register skills. Never download or execute a dependency installer without separate approval and checksum verification.
- Ask before a demo navigates away from the user's current page. If the user already supplied a browser task, continue with that task instead of running a demo.

## Resolve the browser interface

Run:

```bash
_REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null || true)
_GSTACK_DIR=""
[ -n "$_REPO_ROOT" ] && [ -d "$_REPO_ROOT/.skillshare/runtime/gstack" ] && _GSTACK_DIR="$_REPO_ROOT/.skillshare/runtime/gstack"
[ -z "$_GSTACK_DIR" ] && [ -d "$HOME/.skillshare/runtime/gstack" ] && _GSTACK_DIR="$HOME/.skillshare/runtime/gstack"
B="${_GSTACK_DIR:+$_GSTACK_DIR/browse/dist/browse}"
if [ -n "$B" ] && [ -x "$B" ]; then
  echo "READY: $B"
else
  echo "NEEDS_SETUP"
fi
```

If setup is needed, explain the scope and get explicit approval. After approval, follow [Setup and recovery](references/setup-and-recovery.md). Stop if approval is declined.

Use `$B` as the command interface. Its top-level `--help` lists supported navigation, inspection, interaction, visual, snapshot, tab, and server operations. Prefer that interface over recreating browser control with shell scripts. Do not pass `--help` to a subcommand; this CLI treats extra arguments as command input rather than per-command help.

## Connect or reuse

1. Run `"$B" status` and interpret the result in context.
2. If a healthy headed session exists, run `"$B" focus` and reuse it.
3. Otherwise run `"$B" connect`. This user request authorizes opening the visible GStack Browser, but not disturbing a different healthy session.
4. Show the connection output. Require `Status: healthy` and `Mode: headed`; confirm the reported URL is loopback and note the port.
5. If connection or validation fails, read and follow [Setup and recovery](references/setup-and-recovery.md). Diagnose before cleanup.

`connect` launches visible Chromium with the gstack extension and a local sidebar agent. It does not pair with the user's already-running Chrome.

## Confirm the side panel

Tell the user where to look:

1. In the GStack Browser window, open the Extensions menu (puzzle-piece icon).
2. Find **gstack browse**, pin it if useful, then click its icon.
3. Confirm the side panel opens and its connection indicator is active.

Ask the user to choose whether the panel is working, the browser is visible but the extension is missing, or the launch failed. Use the host's user-input tool when available; otherwise ask concisely in prose and wait. Do not auto-claim success based only on process status.

For a missing, gray, or disconnected extension, read [Setup and recovery](references/setup-and-recovery.md). Use the port actually reported by `status`; `34567` is the expected default, not a value to force blindly.

## Optional smoke test

If the user has no destination or task, offer a quick visible smoke test. After approval:

```bash
"$B" goto https://news.ycombinator.com
"$B" snapshot -i
```

Ask the user to confirm that both commands appeared in the side panel activity feed. If they did, pairing is complete. If not, inspect status and the extension connection rather than repeating commands.

## Handoff

Briefly tell the user:

- Browser commands and compatible gstack skills will now appear in the side panel activity feed.
- The side panel chat can ask its isolated browser agent to navigate, inspect, click, and fill pages.
- `"$B" focus` brings the window forward; `"$B" stop` ends the controller when the user asks to close it.

Then continue with the user's requested browser task, or ask what they want to browse or test.
