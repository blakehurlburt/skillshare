# Tailnet access for iOS QA

Read this file only when the user requests remote QA. Local USB is the default.
Opening tailnet access requires explicit authorization for the remote identity, the
device, the app, and disclosure of screenshots, accessibility text, and approved
state to that identity.

## Trust boundaries

- The in-app StateServer accepts loopback and CoreDevice tunnel peers. It is never
  exposed directly to the tailnet.
- The Mac daemon owns remote ingress. It opens a tailnet listener only when
  `--tailnet` is requested and the `tailscaled` LocalAPI probe succeeds.
- Bind the remote listener to the Mac's exact Tailscale address, never a wildcard.
  Preserve the separate loopback listener for the local owner surface.
- Tailscale WhoIs supplies the canonical caller identity. The daemon then applies
  its local allowlist, token validation, route allowlist, and capability tier.
- Failure to reach or parse WhoIs fails closed for remote access. It must not weaken
  local or app-side authentication.

The canonical implementation lives in `../daemon/src/index.ts`,
`tailscale-localapi.ts`, `allowlist.ts`, `auth-mint.ts`, `session-tokens.ts`, and
`types.ts`. Read those files when exact arguments or route behavior matter.

## Authorize the smallest remote session

Before adding an identity, establish:

- The user's authorization to expose this app and device remotely
- The canonical WhoIs identity or tag, not a display name
- The minimum tier: `observe`, `interact`, `mutate`, or `restore`
- A short expiry appropriate to the task
- The intended device UDID when minting a device-scoped token
- Whether screenshots, accessibility text, state, recordings, and audit rows may
  leave the host running the iPhone

Do not auto-allowlist a caller. Use the owner-side CLI interface
`gstack-ios-qa-mint grant|revoke|list`; inspect its current help or
`../daemon/src/cli-mint.ts` for parameters. Grant only the approved identity and
tier. Prefer an expiring entry and revoke it after the run.

The allowlist is stored at `~/.gstack/ios-qa-allowlist.json` with mode `0600`. Its
interface is:

```json
{
  "version": 1,
  "entries": [
    {
      "identity": "<canonical WhoIs identity>",
      "capabilities": ["<highest approved tier>"],
      "expires_at": "<ISO-8601 timestamp or null>",
      "note": "<owner-visible purpose>"
    }
  ]
}
```

Capabilities are ordered. A higher tier implies lower-tier routes. The route map in
`../daemon/src/types.ts` is authoritative. Do not widen it to work around a 403.

## Open and constrain ingress

Verify Tailscale is logged in and the daemon user can access its LocalAPI socket.
Start the daemon with remote mode explicitly enabled and set the supported bind
address to the Mac's Tailscale IP. Confirm the reported listener address is not
`0.0.0.0`, `::`, a LAN address, or public interface.

Use the tailnet's own ACL or grants as defense in depth: permit only the approved
identity or tag to reach this Mac and daemon port. The network policy limits who can
connect; the daemon capability tier still limits what an authenticated caller can
do. Both layers must remain in force.

An allowlisted caller may self-mint through `/auth/mint`; WhoIs identity replaces
self-asserted identity. Session tokens are in-memory, default to one hour, and are
hard-capped at 24 hours by the token store. Ask for the lowest tier required by the
next action and include the approved device UDID when available. Never transmit a
token in chat, logs, screenshots, source files, or a committed artifact.

## Observe, audit, and revoke

Remote non-observe actions write to
`~/.gstack/security/ios-qa-audit.jsonl`. Rejected attempts write hashed identity
material to `~/.gstack/security/attempts.jsonl`. Review these when authorization or
rate limiting behaves unexpectedly, but redact them before sharing.

At handoff:

1. Release any active device lock.
2. Revoke the session token and owner allowlist grant.
3. Stop the tailnet listener unless the user explicitly requests continued access.
4. Confirm no wildcard or stale listener remains.
5. Retain only the audit evidence the user needs.

## Failure diagnosis

| Symptom | Check |
|---|---|
| Tailnet listener refuses to open | LocalAPI socket presence, daemon-user permissions, WhoIs parse, and exact bind address |
| `identity_not_allowed` | Canonical WhoIs identity, allowlist spelling, and expiry |
| `capability_insufficient` | Requested route tier versus the explicitly granted tier |
| `rate_limited` | Repeated minting; reuse one valid session or wait for the window |
| `invalid_token` or `expired_token` | Token lifecycle; mint a fresh least-capability token without exposing it |
| `device_not_connected` | Authorized UDID, USB pairing, app launch, and CoreDevice tunnel health |
| `schema_mismatch` on restore | Discard the snapshot and capture one from the current accessor hash |

Do not respond to a remote authorization failure by disabling WhoIs, broadening the
bind address, sharing a local token, granting `restore`, or exposing the app server.
