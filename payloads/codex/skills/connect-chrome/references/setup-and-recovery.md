# Setup and recovery

Read only when the browser binary is missing, connection validation fails, or the side-panel extension does not pair.

## One-time setup

The gstack setup script builds the browser binary and can register or refresh gstack skills. Explain that scope and obtain explicit user approval before running it.

Resolve the existing gstack directory as described in `SKILL.md`, then run:

```bash
cd "$_GSTACK_DIR" && ./setup
```

If `bun` is missing, stop and show the setup script's installation guidance. Installing bun is a separate network and code-execution decision: obtain approval, pin the version, download to a temporary file, verify its published checksum, and only then execute it. Do not pipe a remote installer directly into a shell or guess a checksum.

After setup, resolve `B` again and require an executable `browse/dist/browse` before continuing.

## Connection recovery

Start with evidence:

```bash
"$B" status
```

- Healthy and headed: reuse it; use `"$B" focus` if the window is hidden.
- Healthy but headless: run `"$B" connect` when the user asked for a visible browser.
- Unhealthy or unreachable: locate any state file and inspect its PID before cleanup.

The state file is normally `.gstack/browse.json` under the current repository root. Determine whether its PID belongs to this gstack browse session. Prefer `"$B" stop` for a responsive server. If a live process may be another active user session, ask before terminating it.

For a confirmed stale session, stop the identified process gracefully first. Use a forced kill only if it does not exit, then remove only that stale state file. Do not use broad process-name kills.

Chromium profile locks live in `$HOME/.gstack/chromium-profile`. Remove `SingletonLock`, `SingletonSocket`, or `SingletonCookie` only after confirming no Chromium process is using that profile. Then retry `"$B" connect` once and validate with `"$B" status`. If it still fails, report the outputs instead of looping or clearing more state.

## Extension recovery

Resolve the extension that belongs to the same gstack install as `B`:

```bash
_EXT_PATH="$_GSTACK_DIR/extension"
if [ -f "$_EXT_PATH/manifest.json" ]; then
  echo "EXTENSION_PATH: $_EXT_PATH"
else
  echo "EXTENSION_PATH: NOT_FOUND"
fi
```

If **gstack browse** appears in `chrome://extensions`, make sure it is enabled, then pin and open its toolbar icon.

If it is absent:

1. Open `chrome://extensions` in the GStack Browser.
2. Enable Developer mode.
3. Choose **Load unpacked**.
4. In the file picker, use **Cmd+Shift+G**, enter the resolved extension path, and select it.
5. Pin and open the extension.

If the side-panel indicator stays disconnected, enter the loopback port reported by `"$B" status`. The expected default is `34567`. Do not expose the controller on a non-loopback interface to make pairing work.

If the extension still cannot connect, report the browser status, extension presence, and indicator state, then ask what the user sees. Preserve the current profile and session for diagnosis.
