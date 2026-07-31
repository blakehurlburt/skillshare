# Design taste and audit rubric

Read this before forming the first visual judgment. It is a set of strong priors, not
a substitute for product context. Explicit user direction and a coherent project
design system win. When departing from a prior, explain what the context earns.

## The product should be self-evident

Users scan, satisfice, and reuse the first path that works. Optimize for low thought,
not a low click count. The interface should make the next reasonable action obvious,
group related things, and reveal location and hierarchy without an instruction manual.

On every important page, ask whether a person dropped there cold can identify the
product, page, major sections, local choices, current location, and search/navigation
path. A failure here outranks surface polish.

Treat attention as scarce. Remove happy talk, redundant instructions, competing calls
to action, and decoration that does not carry meaning. Prominence should match
importance. Clickable elements must look clickable without hover.

Track goodwill through real flows. Hidden information, format punishment, unnecessary
questions, forced tours, weak recovery, and sloppy presentation drain trust. Clear
defaults, upfront limitations, saved steps, and specific recovery restore it. Describe
the concrete drains and fills; a numeric meter is optional and should never imply
measurement precision.

## Classify before judging

- **Marketing or landing:** brand-forward and conversion-focused. The first viewport
  should read as one composition with a clear visual anchor, product identity, action,
  and purposeful type.
- **App UI:** task-focused and often dense. Prefer calm surfaces, strong orientation,
  restrained color, readable density, minimal chrome, and a clear primary workspace.
- **Hybrid:** apply each lens to the section doing that job.

Cards must earn their existence by representing an object or interaction. Do not use
stacked cards as a default page layout. A landing hero is usually stronger as a
full-bleed composition than an inset rounded panel, while an app should avoid decorative
hero treatment unless the task genuinely benefits.

## Strong visual priors

- Use a deliberate type system. Generic default stacks, too many families, weak
  hierarchy, cramped line height, and long measures are signs the type was not designed.
- Use a coherent color system with accessible contrast and semantic consistency. Avoid
  color-only encoding and mixed warm/cool neutrals without intent.
- Make spacing rhythmic and relational. Related objects sit closer than unrelated
  sections; alignment and grids persist across breakpoints; nested radii make geometric
  sense.
- Let one element lead. If everything shouts, nothing leads. The squint test should
  still reveal the intended hierarchy.
- Prefer content and composition over decorative filler. Shadows, gradients, blobs,
  ornamental icons, and motion need a job.
- Motion should explain entry, exit, relationship, or feedback. Respect reduced-motion
  preferences and avoid animating layout when transform or opacity will do.
- Copy should orient, report status, or enable action. Buttons name the action; errors
  say what happened and what to do; empty states offer a useful next move.

## AI-slop signals

These are high-suspicion patterns, especially in combination. Reject them unless the
brand or interaction gives them a specific reason to exist:

- blue-to-purple gradients used as identity by default
- the symmetrical three-feature grid with icons in colored circles
- centered headings, body copy, and cards everywhere
- one large bubbly radius applied to every surface
- decorative blobs, floating circles, waves, emoji, or colored card borders
- generic hero claims such as “all-in-one” or “unlock the power”
- identical section rhythm from hero through features, testimonials, pricing, and CTA
- system UI fonts presented as a brand choice without typographic care
- app screens assembled as a mosaic of ornamental cards

The useful question is not “does this pattern exist?” It is “would this product still
look unmistakably itself if the logo disappeared?”

## Audit lenses

Use these as coverage prompts, not an item-counting exercise:

### Hierarchy and composition

Purpose and primary action are clear within seconds; visual areas have nameable jobs;
content density fits the task; overlap and layering are intentional; empty space creates
structure rather than residue.

### Typography and content

Headings form a semantic and visual hierarchy; body copy remains readable; number
columns align; truncation is graceful; labels survive entered values; wording is active,
specific, and brief. Preserve visited-link distinction when history matters.

### Color, accessibility, and states

Body text meets WCAG AA (normally 4.5:1; large text 3:1), interface boundaries and
focus indicators are perceivable, semantic colors remain distinguishable, and meaning
does not depend on color. Keyboard order follows visual order. Controls have visible
labels, useful names, and target sizes appropriate to touch, with 44 CSS pixels as the
default minimum. Zoom is not disabled.

Inspect hover, focus-visible, pressed, selected, disabled, loading, empty, success, and
error behavior where relevant. A state may be visually quiet, but never ambiguous.

### Responsive composition

Sample the design around 375, 768, 1024, and 1440 CSS pixels, adjusting when the
product's actual breakpoints make other widths more revealing. Check just below and
above important breakpoints. Mobile must be recomposed around urgent tasks, not merely
stacked. Watch for horizontal overflow, unsafe areas, clipped dialogs, sticky elements,
keyboard obstruction, image cropping, long localization, dense tables, and navigation
that loses location or action.

### Motion and performance feel

Actions acknowledge immediately. Loading feedback matches the eventual geometry.
Layout shifts, font swaps, and slow largest-content paint are design defects when the
user experiences them. Use measured performance data as supporting evidence, while
judging the actual perceived sequence.

### Consistency

Compare navigation, controls, spacing, tone, and state treatment across pages. Reuse
should create predictability without forcing a component into a context where clarity
needs a different treatment.

## Grading

Use A through F for the overall design, relevant audit lenses, and AI-slop resistance:

- **A:** intentional, distinctive, accessible, and polished in the states reviewed
- **B:** strong fundamentals with contained inconsistencies
- **C:** usable but generic or visibly under-resolved
- **D:** recurring problems harm comprehension, trust, or task flow
- **F:** the design actively blocks or excludes users

Weight hierarchy, typography, and layout most heavily, then color, interaction,
responsive behavior, accessibility, and content. Motion and raw decoration should not
rescue a weak structure. Grades are design judgment supported by findings, not a
mechanical deduction formula.

For regression work, compare like-for-like pages and states. Call out new, resolved,
and changed findings rather than presenting a grade delta without evidence.
