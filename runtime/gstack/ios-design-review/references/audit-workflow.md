# Real-device audit workflow

Read this file when running the audit. It defines the evidence and coverage
contract without prescribing a visual style.

## 1. Connect with the least privilege

Reuse `~/.gstack/ios-qa-session.json` only when the daemon health check passes,
the cached device is still connected, and its accessor hash is valid. Otherwise
follow `/ios-qa` Phase 0-2. Installing DebugBridge, wiring the app, or deploying
a changed build requires the approval described in the main skill.

Use the daemon as an interface rather than inventing parallel command flows:

- acquire and release the device session through `/session/acquire` and
  `/session/release`; keep it alive when the daemon requires heartbeats;
- capture rendered evidence through `/screenshot`;
- capture semantic structure, frames, labels, values, traits, and enabled state
  through `/elements`;
- read `/state/snapshot` only when snapshotable state helps identify or restore
  the current condition.

Start with `observe`. Elevate to `interact` only to reach states through visible
UI. Use `mutate` or `restore` only after explicit approval and after saving a
baseline that can be restored. Never use state writes to claim a real journey
works; state injection can expose a visual state, not verify the transition.

## 2. Build a coverage map before scoring

Derive the screen list in this order:

1. user-provided critical journeys and exclusions;
2. `DESIGN.md`, mockups, product copy, and navigation declarations;
3. SwiftUI view hierarchy, routes, sheets, alerts, menus, and conditional views;
4. the live accessibility tree and what device exploration reveals.

Track each meaningful row as:

| Journey | Screen/overlay | State | How reached | Appearance/size | Evidence | Status |
|---|---|---|---|---|---|---|

Include normal, loading, empty, error, disabled, offline, permission, validation,
destructive-confirmation, and success states that the feature actually has.
Also include light/dark appearance, supported device sizes and orientations, and
large accessibility text where they can materially change layout. Do not create
test combinations the product does not support.

The accessibility tree cannot reveal unreachable or conditional states by
itself. Compare discovered rows with source and declared ground truth. Keep
missing rows visible in the report instead of quietly shrinking the scope.

## 3. Capture evidence

For every covered row:

1. Reach the state through normal UI when practical. Record any state injection
   separately.
2. Save a full screenshot with a stable ID that includes screen, state,
   appearance, and text-size variant.
3. Save or summarize the matching element tree. Check frames and semantics
   against what the pixels suggest.
4. Record build/commit, device model, OS, orientation, appearance, Dynamic Type
   size, Reduce Motion setting, and relevant app state.
5. Note transient behavior that a screenshot misses, such as loading flashes,
   keyboard avoidance, focus movement, scrolling, or animation.

A finding needs enough evidence that another person can reproduce it. Use the
screenshot as the visual source of truth, the element tree for semantics and
geometry, and source references to explain likely causes. Clearly mark any
inference.

## 4. Apply the design lens

Evaluate relevant dimensions across the journey, not as ten isolated checkboxes:

1. **Task clarity and hierarchy:** Can a person tell where they are, what matters,
   and what action is primary without decoding the interface?
2. **Typography and content:** Are type roles, wrapping, truncation, localization,
   scanability, and tone appropriate to the content and Dynamic Type?
3. **Spatial composition:** Do alignment, grouping, density, safe areas, keyboard,
   and scroll behavior form a deliberate rhythm across devices?
4. **Color and material:** Do contrast, semantic color, dark mode, translucency,
   and elevation communicate structure without relying on color alone?
5. **Controls and ergonomics:** Are actions discoverable, correctly prioritized,
   reachable, stateful, and at least 44x44pt where Apple guidance calls for it?
6. **iOS idiom:** Do navigation, sheets, alerts, lists, forms, gestures, menus,
   selection, and destructive actions behave as iOS users expect? Custom UI is
   valid when it preserves those expectations.
7. **System states:** Are loading, empty, error, permission, offline, disabled,
   success, and destructive states intentional and actionable?
8. **Accessibility:** Do VoiceOver order, labels, values, traits, focus, Dynamic
   Type, contrast, Reduce Motion, and non-color cues preserve the task?
9. **Motion and adaptation:** Does motion explain change, respect settings, and
   remain coherent through rotation, interruption, keyboard, and size changes?
10. **Coherence and distinctiveness:** Does the app feel like one product with a
    recognizable point of view, or like unrelated defaults and decorative
    flourishes assembled screen by screen?

Project-specific design intent directs expression. Apple conventions direct
interaction and accessibility unless the project documents a reasoned exception.
Do not impose a universal spacing grid, animation duration, component set, or
visual trend. Explain the perceptual or behavioral consequence of any claimed
inconsistency.

Use scores only when they improve comparison. Rough anchors are: 0 means absent
or actively harmful, 5 means usable but materially inconsistent, 7 means solid,
9 means unusually strong, and 10 means reference-quality for the agreed scope.
The evidence and recommendation matter more than the number.

## 5. Synthesize findings

Prioritize by user harm, journey frequency, cross-screen leverage, accessibility
impact, and confidence. A useful finding contains:

- the affected journey, screen, and state;
- what the user sees or cannot do;
- screenshot and element-tree evidence;
- the design principle or platform behavior involved;
- a concrete recommendation that fits the product language;
- tradeoffs and confidence;
- source location when known.

Distinguish systemic causes (tokens, reusable components, navigation structure)
from local polish. Recommend the smallest coherent fix surface, not a pile of
independent pixel tweaks.

## Recovery

| Symptom | Response |
|---|---|
| `403 capability_insufficient` | Request the minimum missing capability from the owner; do not bypass the daemon. |
| Black or blank screenshot | Confirm foreground app/build, capture elements and state, retry once, then report the missing evidence. |
| Declared screens exceed reachable screens | Keep the rows as not covered and identify the hidden trigger or missing fixture needed. |
| Screenshot and element tree disagree | Re-capture after the UI settles; record timing and treat unresolved disagreement as a finding or limitation. |
| Device disconnects mid-audit | Preserve completed evidence, reconnect through the daemon, and resume from the coverage map. |
