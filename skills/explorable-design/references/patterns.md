# Interaction patterns

Each pattern is named by what the reader does. For each: what it is for,
which principles it serves (ids from `principles.md`), a minimal
implementation note for a single self-contained HTML page (decision D1),
and the failure mode to watch. Library names appear only in the
implementation note.

## Reactive sentence
**What the reader does.** Drags a number that sits inside ordinary prose;
the dependent numbers in the same passage recompute as it moves.
**For.** Letting a written argument carry its simulation; reading at several
depths (`a-calculation-behind-every-number`, `reads-as-normal-text`,
`adjust-only-what-is-understood`).
**Implementation.** A `<span>` per bound value with `data-var` and
`data-min/max/step`; pointer-drag changes the variable; every dependent
span has a formula and re-renders on change. Underline or color is the
only affordance. Victor's Tangle (2011) is the reference implementation;
a hundred lines of vanilla JS reproduce it.
**Failure.** A number that can be dragged before the reader knows what it
is; a recomputed sentence that contradicts its own grammar ("1 parks").

## Explainable number
**What the reader does.** Clicks a computed number to reveal how it was
computed and what it depends on.
**For.** Transparency of the simulation; stepping down from a result to its
calculation (`a-calculation-behind-every-number`,
`show-the-data-and-the-comparisons`, `progressive-disclosure`).
**Implementation.** Outputs marked distinctly from inputs (the climate
essay uses green for inputs, blue for outputs); a click opens an inline
block showing the formula with the current values substituted and links to
the data.
**Failure.** Outputs that look like inputs; a calculation shown as a
formula with symbols but not with the current numbers.

## Slider bound to a variable
**What the reader does.** Moves a slider whose value is visible and whose
effect on the picture is immediate.
**For.** Controlling a parameter before abstracting over it
(`control-before-abstract`, `no-hidden-state`).
**Implementation.** `<input type="range">` with the value printed beside
it and its units; a label that says what it changes; sensible range and
step; the pre-set value is the case the prose discusses. Redraw on
`input`, not `change`.
**Failure.** A slider with no printed value; a range that includes
meaningless values; a slider that lags.

## Time scrubber
**What the reader does.** Drags through time: forward, back, stop, jump.
**For.** Escaping real time; dwelling on a moment; comparing moments
(`control-before-abstract`, `show-the-steps`).
**Implementation.** A range input over the step index driving a pure
`render(state_at(t))`; precompute the run so any `t` renders instantly;
optional play button that moves the same scrubber. Never make the scrubber
the only way to see the whole run (see *Trajectory*).
**Failure.** A play button with no scrubber; a scrubber that re-simulates
from zero on every move.

## Lock one, vary the other
**What the reader does.** Clicks a control to lock it at a value, then
skims another control against it.
**For.** Exploring two parameters without a two-dimensional view yet
(`control-before-abstract`, `step-up-by-abstracting`).
**Implementation.** Click toggles a `locked` flag drawn on the control;
hover-to-scrub applies only to unlocked controls.
**Failure.** Two sliders that both respond to the same gesture so the
reader cannot hold one still.

## Trajectory (abstract over time)
**What the reader does.** Sees the whole path of the moving thing at once
instead of the thing at one moment.
**For.** The first step up the ladder; patterns over time
(`step-up-by-abstracting`, `show-the-steps`).
**Implementation.** Draw the precomputed run as a polyline over the same
picture the concrete view uses; keep axes and scale identical so the reader
recognizes it; drop the time control or turn it into a marker (see *Step
down by pointing*).
**Failure.** A trajectory drawn in a different coordinate system from the
concrete view, so the reader cannot connect them.

## Overlay (abstract over a parameter)
**What the reader does.** Sees the trajectories for every value of a
parameter drawn on top of one another.
**For.** Bundles, limits and spreads across a parameter
(`step-up-by-abstracting`).
**Implementation.** Loop over the parameter's range, precompute each run,
draw each thin and translucent; highlight one on hover. Only works when
all runs share an environment; if the environment varies too, use *Small
multiples* or *Coordinate transformation*.
**Failure.** Overlaying runs from different environments, which cannot be
read (the Ladder says so).

## Small multiples
**What the reader does.** Scans a grid of the same picture repeated across
values of a parameter.
**For.** Seeing a range of behavior when overlaying would tangle
(`step-up-by-abstracting`, `multiple-representations-move-together`).
**Implementation.** One small canvas per value, identical scale, laid out
in the parameter's order, with the value printed on each. Hover a cell to
enlarge it in the main view.
**Failure.** Cells too small to read; cells at different scales; too many
cells to compare.

## Coordinate transformation
**What the reader does.** Sees the trajectories warped into a common space
so that cases from different environments line up.
**For.** Comparing what cannot be overlaid raw (`step-up-by-abstracting`).
**Implementation.** Choose a transform that normalizes the varying
environment (unbend the road: plot deviation from center against progress
along the road); explain the transform with a step-down so the reader can
see one case in both spaces.
**Failure.** A transformed view with no way back to the raw case, which
the Ladder calls "too abstract to make sense of on its own".

## Metric plot (measurement against parameter)
**What the reader does.** Reads a plot of one summarizing number against
a parameter, and points at any bar or point to see the case behind it.
**For.** Answering "which value is best" with the whole shape, not a
number (`a-swept-plot-not-a-number`, `step-up-by-abstracting`).
**Implementation.** Sweep the parameter, compute the metric for each run,
draw bars or a line; on hover, render that run in the concrete view and
highlight the bar. Mark regions where the metric is undefined (the red
half of the skateboard plot).
**Failure.** An optimum reported without the plot; a plot whose points are
not linked to cases.

## Heat map (two parameters)
**What the reader does.** Sees a metric over a two-dimensional parameter
space as color, and points at a cell to step down two levels, or at an
axis to step down one.
**For.** The third rung (`step-up-by-abstracting`, `step-down-by-pointing`).
**Implementation.** Precompute the grid; draw with a sequential color
scale and a legend; hover a cell to render that case; hover a row or column
header to render the overlay for that value.
**Failure.** A heat map with no step-down; a color scale with no legend;
a grid too coarse to show the structure.

## Step down by pointing
**What the reader does.** Hovers or clicks a mark in any abstract view and
sees the single concrete case it summarizes.
**For.** Making every abstraction enterable; explaining patterns
(`step-down-by-pointing`, `multiple-representations-move-together`).
**Implementation.** Every abstract mark carries the parameters of its
case; hover sets those parameters on the shared state and every view
re-renders; the concrete view shows the case, the other abstract views
highlight it.
**Failure.** Abstract views that are pictures, not indexes into cases.

## Linked views
**What the reader does.** Points at something in one view and sees the
same thing highlighted in every other.
**For.** Building associations between representations
(`multiple-representations-move-together`, `step-down-by-pointing`).
**Implementation.** One shared state object; every view is a function of
it; a `hover` field in the state that each view draws its own way.
**Failure.** Views that share data but not hover; views in tabs.

## Play the object
**What the reader does.** Acts out the object's rule (walk the square,
be the turtle, push the ball) to predict what the simulation will do, then
runs it.
**For.** Identification; debugging by intuition (`identity-and-metaphor`,
`object-to-think-with`, `errors-are-fixable`).
**Implementation.** Let the reader issue the object's own commands one at
a time and watch each take effect; show the object's state (position,
heading, velocity) as it goes; allow a "predict, then run" step where the
reader places a marker before the simulation moves.
**Failure.** A simulation whose rule differs from the one the reader is invited
to act out.

## Direct manipulation on the picture
**What the reader does.** Drags the point, angle, threshold or shape in the
picture itself rather than a control beside it.
**For.** Fewer actions between intention and effect
(`direct-manipulation-on-the-picture`).
**Implementation.** Hit-test the picture's handles; on drag, update the
bound variable and re-render; draw the handle as a handle. Keep a slider
for values the picture has no natural place for.
**Failure.** Invisible handles; handles too small to hit on a phone.

## Step-through sequence
**What the reader does.** Presses next to advance a picture one stage at a
time (a decade, a step of an algorithm, a stage of a derivation).
**For.** Processes with discrete stages; the smallest explorable
(`show-the-steps`, `mind-size-bites`).
**Implementation.** An array of states and a stage index; previous/next;
the caption for the stage in prose beside the picture; all stages reachable
directly as well.
**Failure.** Stages the reader cannot go back to; captions that carry the
argument while the picture decorates.

## Progressive disclosure
**What the reader does.** Expands a detail where it is, on demand.
**For.** Three depths of reading (`progressive-disclosure`,
`reads-as-normal-text`).
**Implementation.** `<details>` or an inline expander at the point in the
prose; never a modal; the collapsed state is complete on its own.
**Failure.** Detail that must be opened to make sense of the page; detail
that opens somewhere else.

## Pre-set case and reset
**What the reader does.** Arrives at an interactive already showing the
case the prose discusses, and can return to it in one gesture.
**For.** Guided attention and safety (`the-author-holds-up-their-end`,
`always-a-way-back`, `empty-state-shows-what-to-expect`).
**Implementation.** Initial state chosen by the author; a small reset that
restores it; optionally a named list of the cases the prose refers to,
each a single click.
**Failure.** An interactive that opens blank or at a default nobody
chose; no way back after wandering.

## Snapshot and share
**What the reader does.** Saves or shares the state they reached: the
parameters, the view, a variant of the simulation.
**For.** The product belonging to the reader
(`the-product-belongs-to-the-reader`).
**Implementation.** Serialize the state into the URL hash; a "copy link"
control; for editable simulations, export the simulation as text.
**Failure.** Exploration that vanishes on reload.
