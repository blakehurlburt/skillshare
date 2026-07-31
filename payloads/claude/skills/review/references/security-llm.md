# Security and LLM Trust

Use this rubric when the diff handles identities, permissions, bearer material, user or third-party
input, LLM output, templates, URLs, files, subprocesses, secrets, cryptography, or privileged tools.

## Map trust boundaries

Name the actor, the value crossing the boundary, the parser or validator, and the privileged sink.
Trace the value end to end rather than flagging a dangerous-looking function in isolation. Account
for transformations such as decoding, normalization, serialization, redirects, and storage.

## Authentication and authorization

Separate identity proof from permission to act on a specific resource. Confirm that enforcement is
on the server-side path that performs the action, defaults closed, and uses the intended tenant or
owner. Examine route wiring, middleware order, object lookup scope, role changes, token expiry and
revocation, and confused-deputy paths.

For bearer tokens used in password reset, email verification, magic links, invitations, APIs, or
sessions, audit every secondary copy. Logs, analytics, URLs, referrers, database mirrors, queues, and
error reports can outlive the primary token store. Hashing the main copy is not sufficient if a raw
copy survives elsewhere. Check single-use and expiry semantics under concurrent redemption.

## Input, injection, and rendering

Validation should match the sink, not merely establish that input has a type. Trace database
queries, shell arguments, filesystem paths, templates, headers, redirects, deserializers, and HTML
escape hatches.

Establish whether:

- query values are bound separately from query structure;
- subprocesses receive argument arrays and avoid a shell when input can influence commands;
- paths are resolved inside an allowed root after normalization and symlink behavior is understood;
- fetched or redirected URLs restrict schemes, hosts, credentials, redirects, and private network
  destinations where SSRF matters;
- output is escaped for its final context and raw HTML or template execution is justified;
- webhooks and serialized payloads are authenticated before parsing or acting when protocol permits;
- errors do not expose secrets, credentials, internal queries, or sensitive personal data.

Do not report injection from variable input alone. Show how the value reaches executable structure
without the sink's effective boundary or escaping.

## LLM output is untrusted input

Treat model text, structured output, citations, tool arguments, generated URLs, and retrieved content
as attacker-influenced. Prompt instructions are not validation.

Follow model output to every consequential sink and ask:

- Is shape, type, length, range, format, and allowed value checked independently?
- Is authorization recomputed from trusted application state rather than accepted from the model?
- Are tool choices and arguments constrained to the user's authority and the current task?
- Can generated URLs reach internal services, local files, or credential-bearing endpoints?
- Can retrieved or stored content inject instructions into a later privileged model call?
- Can malformed output partially write data, send a message, spend money, or trigger a retry storm?
- Are fallbacks safe when parsing fails or a field is absent?

For stored prompt injection, identify the later retrieval and privileged execution path. Merely
storing model output is not itself a vulnerability.

## Secrets and cryptography

Look for secrets in source, logs, exceptions, client bundles, URLs, fixtures, and generated artifacts.
Confirm that secret comparison, token generation, password hashing, encryption mode, nonce or IV
handling, and key separation use an established library for the actual security goal.

Avoid generic cryptography advice. A finding must connect the primitive or exposure to a concrete
attack in this context. Verify framework defaults and versions before recommending a replacement.

## Evidence standard

A security finding should identify the attacker capability, the trust boundary crossed, the code
path, the missing or ineffective guard, and the resulting privilege or data impact. Search for
upstream validation and downstream enforcement before reporting. If exploitability depends on an
unknown deployment fact, state that dependency and lower confidence rather than assuming it.
