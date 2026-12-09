---
name: explorable-design
description: >-
  Build interactive explanations people learn by playing with: change a value,
  see what happens. Designs, builds and reviews explorables, drawing on Bret
  Victor, Seymour Papert and Michael Nielsen. Use it whenever someone wants a
  system, algorithm, simulation, mechanism, policy or quantitative argument
  explained interactively, asks for an interactive diagram, figure, chart or
  demo, a reactive document, a simulation for teaching, a microworld or
  learning environment, a notation or representation designed, or says "make
  this interactive", "let them play with it", "show what happens when",
  "help people get an intuition for"; and whenever such a page is being
  reviewed or improved. Trigger on the situation, not the word: the sources
  this is built from rarely say "explorable". Hand off to the dataviz skill
  when the request is a chart of data with no simulation behind it.
---

# Explorable design

Guidelines distilled from Bret Victor, Seymour Papert, Michael Nielsen,
Dynamicland, and Google's Material and data-visualization guidance,
with every principle traced to a located quote.
The references ship beside this file; paths below are relative to this skill's directory.

## The one thing to get right

**Choose the representation before any widget.** What the reader will
manipulate and watch is what they will understand; a static diagram with
a slider bolted on adds nothing the paper version lacked. Every other
rule below serves this one. If you cannot say what the reader will be
able to see that they could not see on paper, stop and find it.

## The procedure

Work the stages in order; each names the reference to read at that point.
`references/principles.md` holds the principles (rule, why,
pattern, failure, check, sources); read a layer when its stage
comes up rather than the whole file.

**0. Find what exists.** Before designing, find two or three good
explorables on the topic: PhET, oPhysics, Walter Fendt, Desmos,
explorabl.es, Nicky Case, Bret Victor, Google's interactives,
`references/examples.md`. Load each (if you cannot, say the links are
unchecked); keep only those that are free, need no
login and run in a browser. Note what each does well and the gap it leaves.
Link them in the output and build only what fills a gap; if nothing is
missing, recommend the existing one instead of building.

**1. Name the mental model** (principles, Layer A and the "Before any
widget" stage of `references/checklist.md`).
- Write three lines: what advances (time, steps), what rules it obeys,
  what it is fed. Each becomes a family of controls.
- Pick the one object the reader will act on and can identify with; give
  it visible state and a small vocabulary. Give a screen presence to every
  invisible noun the explanation depends on (a velocity, a force, a
  trajectory, a policy).
- Ask what the expert privately pictures, and build that, not the
  textbook's symbols. Treat the subject's central principle as the
  interface: its objects are the handles, its relationship is what the
  reader watches hold or break.
- Every number the argument asserts gets a calculation behind it the reader can
  inspect and edit.

**2. Lay out the ladder** (Layer B; `references/patterns.md`).
- Rung zero: one concrete case, fixed values, drawn as the thing itself,
  pre-set to the case the prose discusses. Nobody touches anything yet.
- Then one control at a time, time first: scrub, reverse, jump; lock one
  control to skim another.
- Then step up: a view that shows the system for every value of a control
  at once (trajectory, overlay, small multiples, a metric against the
  parameter). Offer more than one such view.
- Every abstract view steps back down by pointing: hover a mark, see its
  case. Link the views so one gesture moves all of them.
- Let the reader use each idea before it is named; one idea per section,
  one new control per section; the simplest version first, then change one
  thing.

**3. Build** (`references/patterns.md`; Layer C).
- Target: a single self-contained HTML file, inline JS and SVG, no build
  step. It must run in a sandboxed iframe (`sandbox="allow-scripts"`): no
  network requests and no same-origin storage (localStorage, cookies). One
  shared state object; every view a pure function of it; precompute runs
  so any scrub renders instantly.
- At 390 px wide nothing scrolls sideways, and a control and the thing it
  changes are both in the first screen, with no hero or header block above
  them.
- Compute what the reader sees by running the simulation, never by plotting
  the formula about it, so the reader can catch the approximation and the
  tool obeys the world's arithmetic.
- No hidden state: every action a visible effect; every value the simulation
  computes visible where it is computed, beside what it should be compared
  to.
- The page reads as normal text with nothing touched. Mark what is live
  with one quiet convention and say it once. Adjustable numbers are
  labeled before they are adjustable.
- Craft: bars from zero and shared scales; motion only to carry a mark
  from old to new; each color with one job and nothing by color alone;
  nothing blank on load; a reset that restores the pre-set case.

**4. Keep the challenge** (Layer D).
- For each section, write down what the reader has to work out that the
  page does not tell them. Provide the means and the question, not the
  answer. When a tester asks for the hint that gives it away, add a better
  question instead; "this is boring" is the feedback to act on.
- Wrong states are kept, seen and fixed, never blocked or erased. Where
  the simulation contradicts common sense, find the simpler case where the
  reader's intuition is right and bridge from there; never put the
  intuition down with the formula.
- Name the wrong mental models readers bring and open with a case that makes each
  predict wrongly. Ask for the reader's prediction before the run and keep
  it beside the result; let them skip the question, never lock the page.
- Admit more than one way in: the reader who reads the formula and the one
  who nudges things; the view from outside and the way inside.
- Let the reader keep and share what they reached: state in the URL, a
  named scenario, an exported simulation.

**5. Review** (`references/checklist.md`, then `references/anti-patterns.md`).
- Before any checklist item, write three lines from the rendered first
  screen alone: what problem the page addresses, whether it is one world
  (one state, every view a function of it), and what a newcomer would say
  it is about. A gap between those lines and the brief is the first
  finding. A report that does not open with them is sent back.
- Walk the checklist in order; each item names its principle. Any "no"
  is a finding with a source behind it.
- Ask what a reader will most likely do with this in their situation in the
  first minute, and what the design gave up (speed for fidelity, spectacle
  for honesty) and what that costs them.

## What not to do

- Do not drop the reader in a sandbox: the author holds up their end.
- Do not open with the formula, and do not use it to override an intuition.
- Do not leave a control with no visible effect, or a value without a label.
- Do not build a ladder that only goes up.
- Do not remove the difficulty because it was asked for.
- Do not mistake "an article with interactive pictures" for an argument
  whose simulation the reader can rebut.

`references/examples.md` lists named explorables to point at.

## Boundaries

- A chart of data with no simulation behind it is the `dataviz` skill's job.
- A lesson plan or course is `k12-lesson-design` or
  `adult-learning-design`; this skill designs the artifact those may call
  for.
