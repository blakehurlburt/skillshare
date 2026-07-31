# Discovery and reconciliation

Read this when a sync is actually needed. Discover from the app and the selected
upstream source instead of assuming one fixed project layout or file list.

## Bound the app-side work

Identify the app repository root, its Swift source root or roots, the installed
generated directory, the scheme and package that compile it, and the current
branch or detached state. Inspect full repository status, then record the status
and content hashes of the intended targets separately. Unrelated dirty files
belong to the user.

Inventory installed bridge artifacts from their generated headers and build
references. Common template-backed outputs include `StateServer.swift`,
`DebugOverlay.swift`, `Package.swift`, `Bridges.swift`,
`DebugBridgeManager.swift`, and `DebugBridgeWiring.swift`; the source tree may
contain more or fewer. `StateAccessor.swift` is generator-owned. Include
Objective-C bridge outputs only when the app actually installed them.

Read `DebugBridgeGenerated/.gstack-version` when present. Missing version
metadata means "unknown installed version," not permission to assume the file is
disposable. Also inspect the app's `@Observable` types and the fields explicitly
marked `@Snapshotable`. Keep generated output out of the scan input.

## Select one upstream source

Use a gstack development checkout when the current task is explicitly changing
or validating gstack and that checkout contains both `ios-qa/templates/` and the
accessor generator package. Otherwise use the installed `ios-qa` directory
associated with this skill collection. Environment-configured and conventional
install roots are candidates, not proof by themselves.

A valid source has the templates needed by this app and a runnable generator
whose source can be inspected. Record the resolved root and the best available
revision evidence: its version file, enclosing release version, Git commit, or a
hash of the relevant template and generator files. Never combine a newer
template directory with a generator from another installation. Do not use a
network copy as a fallback.

## Build the proposed change set

Map each installed target to its upstream origin and classify it:

- generator-owned output to regenerate;
- template-backed and unchanged from known provenance;
- template-backed with explicit `GSTACK-EDIT-LINE` edits;
- locally divergent with no reliable base;
- obsolete or newly introduced upstream artifact.

Generated headers, Git history, an old-version template when locally available,
and semantic comparison after rendering are all useful provenance. Absence of a
`GSTACK-EDIT-LINE` marker is not proof that replacement is safe. When no base is
available, treat unexplained divergence as user work and propose a conservative
merge.

Version equality alone is not a no-op test. Compare the selected upstream inputs
and the app's snapshot schema. Conversely, a version mismatch is not sufficient
reason to overwrite a file whose rendered content is already current.

The preview sent for approval should name:

- every target and whether it will be generated, replaced, merged, added, or
  removed;
- the exact upstream root and revision evidence;
- local edits and how each will be retained;
- the source boundary supplied to code generation;
- the verification surfaces available on this machine;
- the backup location and rollback behavior.

Do not create backups or edit the app until this concrete write set is approved.

## Make recovery material

After approval, preserve every existing target before changing it. Store the
copies outside the generated directory, under a timestamped sync-specific
location that will not be compiled or staged accidentally. Write a small manifest
containing original absolute paths, pre-sync hashes, upstream root, and revision
evidence. Verify the copies can be read and match their recorded hashes.

A clean tracked file is also recoverable from Git, but that does not replace the
targeted backup. Do not use a blanket stash, reset, checkout, or restore. Those
operations can capture or erase unrelated work.

## Reconcile the files

Inspect the chosen generator's actual CLI or package interface, then invoke it
with the narrow app source root and intended generated output directory. Do not
invent a wrapper or option because an older skill mentioned it. In particular,
some generator versions scan recursively without an exclude option; select an
input boundary that omits tests and fixtures, or stop and ask if no safe boundary
exists.

Treat the generator output as an atomic artifact. Preserve its generated header,
do not splice accessors by hand, and capture the generator's reported cache or
schema evidence. A cache hit still requires comparing the resulting file.

For template-backed targets, understand the render step before writing. Never
copy raw template placeholders into the app. Carry each `GSTACK-EDIT-LINE`
customization forward semantically, and preserve other established app bindings,
names, package identities, or wiring that differ from the template. If retaining
a customization would conflict with a security or API change upstream, stop and
ask with the concrete conflict.

Update installed version metadata only after all selected artifacts have been
reconciled. Preserve file modes and line endings. Finish with a scoped diff and
confirm that only the approved targets changed.
