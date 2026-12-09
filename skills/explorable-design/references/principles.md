# Principles

Generated from `principles.yaml` by `scripts/build_references.py`; edit the YAML.
Each principle: the rule, why, the pattern abstracted from the sources,
the failure it prevents, and the check a reviewer asks. `Sources:` lines cite `source-id:line`
in the corpus the catalog was built from, which is not distributed with this plugin.

## Layer A — Why the medium matters

### representation-is-the-understanding

**Rule.** Choose the representation first; it is what the reader will understand, not a picture of it.

**Why.** Our representations of a system are how we understand it; new representations of thought (numerals, notation, the data plot) have been the largest leaps in what a culture can think. A screen used to reproduce a paper representation adds nothing.

**Pattern.** Before any chart or widget, write down what the reader will be looking at and what it stands for: which objects appear, which quantities are visible, which relationships can be seen rather than inferred. Then ask what this representation lets the reader see that the paper version could not (behavior over time, all cases at once, the effect of a change). If the answer is nothing, the medium is being wasted.

**Prevents.** An interactive page that is a static diagram with a slider bolted on; a "dynamic" figure that shows nothing the printed one did not.

**Check.** Name one thing the reader can see here that they could not see on paper. If there is none, why is this interactive?

Sources: `media-for-thinking:16`, `cdg-research-agenda:93`, `cdg-research-agenda:29`, `mindstorms:1885`

### reify-the-hidden-representation

**Rule.** Find the picture experts privately think with and put it on the screen.

**Why.** Experts reason with representations they never publish, because the medium could not carry them; those pictures are where their apparent magic comes from, and the dynamic medium can carry them.

**Pattern.** Ask an expert (or the sources) how they actually picture the system when they reason about it, as opposed to how the textbook states it. Build that picture: the energy surface for one-dimensional motion, the phase-space trajectory for a differential equation, the fan of trajectories for a projectile. Make its parts manipulable. The textbook form can sit beside it, not instead of it.

**Prevents.** An explorable of the textbook's symbols, animated, that still never shows the thing the expert sees.

**Check.** Which representation is this built on: the one in the textbook, or the one an expert draws on a napkin?

Sources: `thought-as-technology:252`, `thought-as-technology:304`, `kill-math:108`

### reify-the-deep-principle

**Rule.** Treat the subject's central principle as the interface: make its objects and relationships the things the reader handles.

**Why.** A principle written as algebra leaves its connections implicit; an interface that makes the principle's objects explicit and manipulable turns a non-intuitive result into a source of intuition, and mastering the interface becomes mastering the subject.

**Pattern.** State the principle. List the objects it relates and the relationship it asserts. Give each object a screen presence and let the reader move it; make the relationship visible as something that holds or breaks while they move it (a line that stays level, a sum that stays 360°, a quantity that is conserved). The reader should not be able to use the interface well without having absorbed the principle.

**Prevents.** An interface whose mastery teaches nothing about the subject (the Word failure); a formula displayed beside a picture with no relationship between them.

**Check.** Could someone become fluent with this interface and still not understand the principle? If yes, the principle is not in the interface.

Sources: `thought-as-technology:453`, `thought-as-technology:466`, `mindstorms:6504`

### adapt-the-thing-to-the-human

**Rule.** The tool's job is to translate the inaccessible into something the reader can see and feel; do not ask the reader to imagine what a symbol means.

**Why.** Symbol-shuffling is a pencil-and-paper interface that most people cannot use; humans are pattern-matchers who win with visual patterns and lose with logical inference. Microscopes, tweezers and calculators adapt things to our limits; representations should too.

**Pattern.** For every quantity or relationship in the explanation, ask how the reader will feel it, not read it: a magnitude as a length or area beside a familiar one, a rate as motion, a relationship as two things moving together, a negligible term as something visibly small. Where the source insists on a symbol, keep the symbol but bind it to the felt version so the reader can point at what it means.

**Prevents.** A page where the reader must mentally simulate what the formula does; a chart of numbers the reader cannot feel the size of.

**Check.** Point at each quantity: can the reader see how big it is and what it does, without translating a symbol?

Sources: `kill-math:67`, `kill-math:53`, `ladder-of-abstraction:421`, `cdg-research-agenda:761`

### object-to-think-with

**Rule.** Build around one object the reader can identify with, that carries the subject's ideas inside it, and that has a place in the culture.

**Why.** Papert's gears and Turtle worked because three things intersected: cultural presence, embedded knowledge, and personal identification. The object is a transitional thing between what can be touched and what the subject talks about; it is what makes the abstract handleable.

**Pattern.** Pick the one thing in the explanation the reader will act on and think through: a particle, a vehicle, a cell, a proposal, a wave. Give it a state the reader can see (position and heading; a set of numbers), a small vocabulary of things it can be told, and enough relationship to the reader's body or experience that they can ask "what would I do if I were it". The subject's ideas should be consequences of playing with the object, not annotations beside it.

**Prevents.** A simulation whose objects are shadows of numbers in variables that the reader cannot touch, be, or reason from inside.

**Check.** What is the object here, and can the reader be it? What does it know, and what can it be told?

Sources: `mindstorms:970`, `papert-microworlds:140`, `thought-as-technology:84`, `learnable-programming:512`

### notation-is-an-interface

**Rule.** Judge every notation, label and vocabulary on the page as a user interface: does it show what the reader needs, match how they think, and show what they can do?

**Why.** A notation that fails those three tests is unusable the way a command line is unusable, however well it is taught; and the language used colors the whole culture that grows around the thing.

**Pattern.** For each symbol, name and control: what does it stand for, is that visible in context, and does its name say what it does? Prefer names and forms the reader can read without a legend; put units and meaning on the number, not in a footnote; make every argument or parameter understandable where it appears. If a notation from the subject must be kept, show its meaning beside it until the reader has it.

**Prevents.** Sliders and numbers whose meaning must be guessed; a legend the reader has to keep consulting; a subject-specific notation dropped in unexplained.

**Check.** Cover the legend and the prose: can the reader still tell what every number and control means?

Sources: `kill-math:133`, `mindstorms:1779`, `learnable-programming:607`, `papert-twenty-things:89`

## Layer B — How to design one

### name-the-anatomy

**Rule.** Before designing, name the system's independent variable, its structure, and its data.

**Why.** Every system to be explained has the same anatomy: something that advances (usually time), the rules it obeys, and the environment or input it is fed. The ladder is climbed one of these at a time, and a design that has not named them cannot say what its controls control.

**Pattern.** Write three lines: what advances (time, steps, iterations, messages); what rules the thing obeys (the algorithm, the equations, the policy); what it is fed (the terrain, the dataset, the assumptions). Each becomes a family of controls and abstractions. If the data has no dimensions the reader can push ("more of this, less of that"), invent them, because random data cannot be explained.

**Prevents.** A control panel that mixes parameters of the rules with parameters of the environment; an explorable that cannot vary its data because the data has no knobs.

**Check.** Which controls change the rules, which change the input, and which move through time? Is any of the three missing?

Sources: `ladder-of-abstraction:336`, `ladder-of-abstraction:177`, `ladder-of-abstraction:348`

### concrete-before-abstract

**Rule.** Show one concrete case with visible state before any parameter is abstracted over.

**Why.** Readers build an abstraction from cases they have manipulated; shown first, the abstraction has nothing to attach to. The fully concrete rung is not a beginner's rung: experts return to it to stay grounded, and concrete thinking is a valid way of knowing, not a stage to leave.

**Pattern.** Open with a single instance of the system running with fixed values for every variable, drawn as the thing itself (the vehicle on its route, the ball in flight, one household's budget), not as a chart of it. Only then offer one control that varies one parameter, and let the reader watch the same instance change. Abstractions (all values at once, trajectories, metrics) come after the reader has a feel for one case, and the concrete case stays reachable from every rung. The first case is a worked example, playing all the way through with every output visible, and no question mark or placeholder stands in for what the system does.

**Prevents.** A slider-covered page where the reader does not know what any slider changes; an aggregate view with no instance under it.

**Check.** Can the reader name what each control changes from the first screen alone, before touching anything? Does the first case play through with every output visible? An invariant fails on any "?" or neutral placeholder in the first scenario's first paint.

Sources: `ladder-of-abstraction:33`, `ladder-of-abstraction:364`, `learnable-programming:395`, `papert-epistemological-pluralism:97`

### control-before-abstract

**Rule.** Every guessed constant, including time, becomes a control the reader can move freely, before any view abstracts over it.

**Why.** To understand a system you must explore it, and to explore you must move under your own control: forward, back, stop, jump. Real time is a cage; a hard-coded constant is a guess the reader cannot test.

**Pattern.** Give time a scrubber, not only a play button, so the reader can dwell, reverse and jump. Turn each constant in the rules into a control with a visible value and a sensible range. Let a control be locked at a value so another can be skimmed against it. Only after the reader has moved a parameter and watched the case respond does a view that shows all its values at once make sense.

**Prevents.** An animation the reader can only watch; a parameter the author chose that the reader cannot question.

**Check.** Can the reader stop time, run it backwards and jump to a moment? Is there a number in the rules the reader cannot change?

Sources: `ladder-of-abstraction:61`, `ladder-of-abstraction:77`, `learnable-programming:163`, `papert-microworlds:82`

### step-up-by-abstracting

**Rule.** Step up by devising a representation that shows the system for every value of a parameter at once, so the control disappears into the picture and patterns appear.

**Why.** Abstraction exists to bring out high-level patterns that are invisible from the ground; there are usually several abstractions of the same variables, and each shows different patterns.

**Pattern.** For a parameter the reader has controlled, draw the whole family: the trajectory instead of the moving object (over time); overlaid trajectories, small multiples, or a transformed space (over a parameter); a metric plotted against the parameter. Offer more than one such view when they show different things. The control that was absorbed should vanish or become the axis of the new picture.

**Prevents.** Being stuck on the ground (only single cases) or in the clouds (only aggregates); a parameter that can be varied but never seen whole.

**Check.** For each control, is there a view that shows all its values at once? Is there more than one?

Sources: `ladder-of-abstraction:157`, `ladder-of-abstraction:177`, `media-for-thinking:76`, `simulation-practical-tool:150`

### step-down-by-pointing

**Rule.** Every abstraction offers a way back down to a concrete case, ideally by pointing at the abstraction itself.

**Why.** A ladder that only goes up is useless; the explanation of a pattern is found by comparing concrete instances, and a confusing abstraction becomes legible once the reader can step down from it. The insight lives in the transitions.

**Pattern.** Wherever the reader sees a trajectory, an overlay, a bar or a heat-map cell, hovering or clicking it should show the single concrete case it summarizes, in the concrete view, with its parameters set. Link the views so pointing in one highlights the corresponding thing in the others. Stack the rungs on one screen when the abstraction is hard, so the reader can drive the concrete case and watch the abstract marker move.

**Prevents.** An abstraction the reader can look at but not enter; a heat map with no way to see what a cell is.

**Check.** Pick any mark in any abstract view: can the reader get from it to the concrete case it stands for, in one gesture?

Sources: `ladder-of-abstraction:131`, `ladder-of-abstraction:200`, `ladder-of-abstraction:268`, `media-for-thinking:86`

### multiple-representations-move-together

**Rule.** Show the same behavior in several representations that respond to the same change at the same time.

**Why.** Each representation gives a different insight; watching them dance together builds the associations that intuition is made of. One way of understanding is no way.

**Pattern.** Beside the primary picture, add two to five other views of the same state (the equation with live values, a diagram of structure, a plot over time, a plot over a parameter, a plain-language sentence). Bind all of them to the same controls so one drag moves everything. Keep them in view together rather than in tabs.

**Prevents.** A single chart standing in for understanding; representations in separate tabs that never move together.

**Check.** Move one control: how many views change? Are they visible at the same time?

Sources: `explorable-explanations:146`, `media-for-thinking:64`, `papert-mathematics-educations:221`

### show-the-data-and-the-comparisons

**Rule.** Every quantity the simulation computes should be visible where it is computed, and shown against other values, not alone.

**Why.** People understand what they can see; a simulation that hides its intermediate values makes the reader play pretend with data-phantoms. A single number without context cannot be judged; data is understood by comparison.

**Pattern.** Show intermediate results, not only the final answer: the value at each step, the sub-total, the term that dominates. Place each value beside what it should be compared with (the other scenario, the previous value, the baseline, the range). When there are too many values to read, switch to a visualization of them rather than hiding them.

**Prevents.** A black box that emits a result; a lone number the reader cannot judge as large or small.

**Check.** For the main result, can the reader see the values it was computed from, and what it is being compared to?

Sources: `learnable-programming:231`, `learnable-programming:255`, `media-for-thinking:32`, `learnable-programming:233`

### no-hidden-state

**Rule.** All state is either eliminated or shown; every action the reader takes has a visible effect.

**Why.** An action with no visible effect teaches nothing and breeds superstition; state the reader cannot see is state the reader must imagine, which is the failure the medium exists to remove. Making something visible makes it real.

**Pattern.** List every piece of state the simulation carries (current settings, modes, accumulated values, the phase of an animation). For each, either remove it (pass it explicitly) or draw it on screen, near the thing it affects. When a control changes something not otherwise visible, add a display for it. Never let a click, drag or keypress produce no visible change.

**Prevents.** A mode the reader forgot they set; a control that seems to do nothing; a simulation whose "current" values live only in code.

**Check.** Do anything: did something visible change? Is there a setting whose current value is not on screen?

Sources: `learnable-programming:285`, `learnable-programming:283`, `papert-software-design:265`

### show-the-steps

**Rule.** Make the process visible and tangible, not only its input and result.

**Why.** The steps between ingredients and soufflé are the explanation; shown only the ends, the reader cannot understand how one became the other. Time should be scrubbed, and the whole flow laid out as one solid shape the reader can see at once.

**Pattern.** For any process (an algorithm, a derivation, a simulation, a procedure), let the reader step through it and see the state at each step, and also see the whole run laid out at once (a timeline, a trace, every frame lightly overlaid). Offer more than one granularity where the process has natural chunks (steps and frames; iterations and passes).

**Prevents.** A result that appears all at once; a derivation presented as its first and last lines.

**Check.** Can the reader see the state at any step, and the whole process at once?

Sources: `learnable-programming:147`, `learnable-programming:199`, `media-for-thinking:30`

### simulate-the-actual-thing

**Rule.** Compute what the reader sees from the simulation itself, not from a formula that summarizes it, so the representation obeys the rules of the world it stands for.

**Why.** A picture plotted from the closed-form answer cannot show where the answer is an approximation, cannot handle a case with no formula, and quietly breaks the reader's intuitions when the tool's arithmetic disagrees with the world's. Honesty is the first rule of any chart.

**Pattern.** Drive the picture by running the simulation (step the equations, run the algorithm, evaluate the policy on the data) and let the picture fall out of the run. Show the formula beside it as a claim the run can test. Make sure the tool's arithmetic matches the reader's: a hundred steps of 0.1 equal ten; a bar starts at zero; nothing is rounded into a lie.

**Prevents.** A chart that cannot be wrong because it draws its own conclusion; a simulation that contradicts the reader's common sense because of a shortcut.

**Check.** Where does each pixel come from: a run of the simulation, or a formula about the simulation? Could the reader discover the formula is approximate?

Sources: `explorable-explanations:142`, `simulation-practical-tool:172`, `papert-computer-criticism:227`, `google-dataviz:32`

### the-author-holds-up-their-end

**Rule.** Guide the reader's attention to particular phenomena with prose and staged examples; a sandbox is not an explanation.

**Why.** An explanation needs an author to interpret the simulation and provoke the questions; a widget that says "figure it out yourself" guides no attention. The distinction between an explorable and an interactive picture is the guided attention.

**Pattern.** Above the first interactive, say in one visible sentence what goes wrong for the reader and when, in their words ("during a deploy some of your users can get errors; this shows which, and why"), not the mechanism. Write the argument as prose the reader could follow without touching anything. Place each interactive example at the point in the argument where its question arises, pre-set to the case the prose is discussing, with an instruction that says what to try and what to notice ("drag this to 8° and watch the first turn"). Offer the discovery, then the freedom.

**Prevents.** A simulation dropped on the reader with "play with it"; an interactive that answers no question the text asked.

**Check.** Quote the visible sentence that tells a newcomer what problem they have. For each interactive: what question in the prose does it answer, what is it pre-set to, and what is the reader told to notice? Judgment-only: owned by the first-read lines that open the stage 5 review.

Sources: `explorable-explanations:163`, `explorable-explanations:90`, `wikipedia-explorable:156`, `papert-turtles-long-slow-trip:191`

### reads-as-normal-text

**Rule.** The page must read as ordinary text; nobody is forced to interact, and there are no UI elements shouting for attention.

**Why.** Readers arrive with different depths of interest: the hurried skim, the casual read, the curious adjust, the engaged devise. Forcing interaction loses the first three; interaction should be the way to go deeper, invited by a nudge, not a modal.

**Pattern.** Design the static state first: what the page says when nothing is touched must be a complete, true explanation. Mark what can be touched with a quiet convention (an underline, a color) and say once what the convention means. Keep interactives in place in the flow of the argument rather than in a separate mode. Layer the page so five seconds gives the gist, a minute the shape, and an hour the whole simulation. Cutting prose has a floor: what the picture can say, the prose need not, but the key, the stakes sentence and the reasons a sighted reader needs stay visible. Text moved into a live region for screen readers is text the sighted reader has lost.

**Prevents.** A page that is blank until clicked; a "start" button; controls that dominate the prose.

**Check.** Read the page without touching it: is the explanation complete? Is anything shouting? A word budget is a cap, never a ratchet, and excludes the key and the stakes sentence; an invariant fails when either is missing from the visible page.

Sources: `explorable-explanations:161`, `explorable-explanations:92`, `cdg-research-agenda:395`

### adjust-only-what-is-understood

**Rule.** Let the reader adjust a number only where they already understand what it means; label before you make adjustable.

**Why.** An adjustable value is powerful for a reader who knows what it is and useless as a way of finding out; guessing what unlabeled numbers do is not learning, it is the microwave with blank buttons.

**Pattern.** Introduce each quantity in prose or by showing it on the picture before it becomes draggable; connect the control to the thing it changes visually (a line from the number to the length it sets). Never present a bank of anonymous sliders. When a control is added mid-page, add it where the reader has just met the quantity.

**Prevents.** A row of sliders the reader must experiment with to decode; a scrubbable number whose units are unknown.

**Check.** For each adjustable value: where, before this point, did the reader learn what it is?

Sources: `learnable-programming:369`, `learnable-programming:109`, `learnable-programming:119`

### a-calculation-behind-every-number

**Rule.** Every number the argument asserts is backed by a calculation the reader can inspect and edit; some numbers adjust, some explain, and the reader rebuts by changing the simulation.

**Why.** Readers should not have to believe. Claims without numbers, numbers without context and numbers without their calculation leave only rhetoric; a visible, editable simulation turns a proposal into one point in a space the reader can explore and argue about.

**Pattern.** Distinguish inputs (the assumptions, shown as adjustable and marked one way) from outputs (the consequences, marked another way, each openable to show its calculation and the data it rests on). Recompute every dependent sentence when an input moves. State the sources of data. Make it possible for the reader to disagree with an assumption and see the argument under their assumption.

**Prevents.** A persuasive page whose numbers cannot be questioned; an interactive that lets the reader play but not disagree.

**Check.** Pick a number in the argument: can the reader see how it was computed, change what it depends on, and see the argument change?

Sources: `victor-climate:648`, `victor-climate:676`, `explorable-explanations:227`, `victor-climate:678`, `cdg-research-agenda:399`

### simplest-thing-first-then-iterate

**Rule.** Start with the simplest possible version of the system and the simplest possible law, explore it thoroughly, then change one thing.

**Why.** Understanding and design grow together; the first version is meant to be terrible, and exploring why teaches what to change. A learner cannot own a thing without knowing what kind of thing it is, so the first law of motion must be a simple one, not Newton's.

**Pattern.** Build the toy version first: one object, one rule, one environment. Let the reader find where it fails. Then introduce one change (a parameter, a term, a second object), control it, abstract over it, and explore again. Keep the earlier versions reachable so the reader can compare. Prefer crude and right in its orders of magnitude to accurate and opaque.

**Prevents.** A first version that tries to be the real system and cannot be understood; a change of three things at once.

**Check.** What is the simplest version of this, and does the reader meet it first? What is the one thing that changes next?

Sources: `ladder-of-abstraction:33`, `mindstorms:4719`, `papert-microworlds:134`, `communal-science-lab:305`

### one-world-for-novice-and-expert

**Rule.** Design one world that a beginner can enter in minutes and an expert can still learn from, rather than a version per level.

**Why.** A microworld that serves five-year-olds and adults lets knowledge pass between them because they share the material; chopping by level severs that. Like a language, it is never restricted to baby talk.

**Pattern.** Make the first effect available by the simplest means (one control, one visible change) and make the deepest questions reachable in the same world by adding controls and views rather than by switching to another page. Progressive disclosure is the mechanism: the expert's controls are there, quiet, for the reader who asks.

**Prevents.** A "beginner mode" and an "advanced mode" that share nothing; an explorable exhausted in one minute.

**Check.** What can a newcomer do in the first minute, and what would still reward an expert an hour in, on the same page?

Sources: `papert-microworlds:112`, `papert-microworlds:116`, `papert-twenty-things:574`

### bounded-rich-safe

**Rule.** Bound the world tightly, make it rich inside the bounds, and make it safe to try anything.

**Why.** Confining oneself to a slice of reality simple enough to understand is the central mechanism of learning; a strictly limited world can still be discovery-rich, and safety (no wrong answers, nothing breaks) is what lets a reader explore rather than perform.

**Pattern.** Decide what is out of scope and leave it out entirely rather than half-in. Within scope, scatter things to find: parameter regions with surprising behavior, an emergent pattern, a case that breaks the rule. Make every state recoverable (reset, undo, the pre-set case one click away) and make no state an error.

**Prevents.** A world so open the reader does not know what to try; a world where a wrong move is punished or unrecoverable.

**Check.** What is deliberately not in this world? What is there to discover inside it? Can the reader get back to the start in one gesture?

Sources: `papert-microworlds:64`, `papert-microworlds:72`, `mindstorms:5038`

### thingify-the-invisible

**Rule.** Give a name and a screen presence to the things the subject reasons about but the eye cannot see: a motion, a trajectory, a force, a procedure.

**Why.** Object before operation: learners do not think of a path or a force as a thing with its own identity until it is one on screen; once it is, it can be moved, split, combined and compared, and the theory becomes object-oriented rather than a set of symbols.

**Pattern.** List the abstractions the explanation depends on (velocity, gravity, the trajectory, the algorithm, the policy). For each, draw it as a thing with a location on the page, a name, and handles: the velocity as an arrow the reader drags, gravity as an object that visibly eats vertical velocity, the trajectory as a curve that can be selected and compared.

**Prevents.** A quantity that exists only inside a formula; a "force" the reader must take on faith because nothing on screen is it.

**Check.** List the nouns in the explanation: which have no visible thing on the page?

Sources: `papert-mathematics-educations:115`, `papert-mathematics-educations:193`, `mindstorms:5796`

### use-before-getting-it

**Rule.** Let the reader use the idea to do something they want before the idea is explained; projects first, problems as they arise.

**Why.** The natural order of knowledge is use leading to understanding, and school inverts it; a concept met as the answer to a need ("what was that thing with dots?") is appropriated, a concept met as a definition is memorised.

**Pattern.** Open with a goal the reader can care about (draw the flower, get the vehicle round the corner, find the cheapest plan) rather than a definition. Let the reader hit the limit where the idea is needed, then supply it as the tool that gets past the limit. Name the idea after it has been used.

**Prevents.** A definitions-first page; a concept explained before the reader has any reason to want it.

**Check.** For each concept introduced: what did the reader try to do just before that needed it?

Sources: `papert-mathematics-educations:83`, `papert-computer-criticism:135`, `papert-twenty-things:471`, `mindstorms:2591`

### mind-size-bites

**Rule.** Break the explanation into pieces small enough that no step is incomprehensible, each with a visible product.

**Why.** Modularity is the mind's lever against complexity; a large system can be built without a single step that cannot be understood, and several simple pictures often tell the story better than one complex one.

**Pattern.** One idea per section, one interactive per idea, one new control per interactive. When a figure would need six sliders, split it into a sequence of figures that add one each, and keep the earlier ones on the page. A reader should be able to say what each section taught in one sentence.

**Prevents.** One monolithic simulation with every parameter exposed at once; a section that introduces three ideas.

**Check.** What is the one idea this section adds, and the one control or view that carries it?

Sources: `mindstorms:3872`, `learnable-programming:532`, `material-dataviz:287`

### identity-and-metaphor

**Rule.** Use a metaphor the reader can inhabit, and make sure the metaphor carries the computation rather than sitting beside it.

**Why.** The Turtle works because the reader can be it and reason from their own body; a metaphor with no computational power (a painter placing pixels) leaves all the computation outside the picture, as numbers in variables the reader cannot be.

**Pattern.** Choose the object's metaphor so that the reader can answer "what would I do?" and so that doing it is the simulation's rule (walk in a circle: forward a little, turn a little). The rule the reader acts out should be the rule the simulation runs. Where the reader must reason about the object, "play it" should be a valid method, including for debugging.

**Prevents.** A cute mascot that has nothing to do with how the simulation works; a metaphor that must be abandoned as soon as the reader tries to reason with it.

**Check.** Can the reader work out what the simulation will do by imagining being the object? Is that the same rule the code runs?

Sources: `learnable-programming:512`, `learnable-programming:526`, `papert-beyond-the-cognitive:93`, `mindstorms:4360`

### a-swept-plot-not-a-number

**Rule.** When the question has a best value, answer with a plot across the parameter whose every point is a case, not with the number.

**Why.** A bare number is the sign of an uninteresting question; the plot shows why the answer is the answer, reveals what the reader did not know to ask (the region where nothing works), and connects every point to a trajectory.

**Pattern.** Sweep the parameter over its range, compute the metric for each value, plot metric against parameter, and make each point of the plot step down to its case on hover. Mark the optimum but let the reader see the whole shape, including the failures.

**Prevents.** An explorable that computes a single optimum and stops; a "result" that cannot be inspected.

**Check.** Where the page gives an answer, does it show the space the answer sits in, and can the reader see the cases around it?

Sources: `simulation-practical-tool:150`, `simulation-practical-tool:152`, `ladder-of-abstraction:157`

## Layer C — Craft rules for the interface

### be-honest

**Rule.** Accuracy and integrity first: true axes and baselines, no distortion for effect, motion that never misrepresents, and the data's provenance stated.

**Why.** A chart that distorts to persuade or decorate destroys the trust the whole explorable depends on; a bar that starts above zero misreads at a glance, and unstated data cannot be checked.

**Pattern.** Start bars at zero. Label axes with units. Keep the same scale across views the reader will compare. Let motion move a mark from its old value to its new one and nothing more. Say where the data came from and what was done to it, in the page.

**Prevents.** A truncated axis that exaggerates a difference; an animated transition that implies a path the data did not take; unsourced numbers.

**Check.** Do bars start at zero, do compared views share a scale, does any motion imply something the data does not say, and is the data sourced?

Sources: `google-dataviz:32`, `google-dataviz:38`, `material-dataviz:214`

### direct-manipulation-on-the-picture

**Rule.** Prefer acting on the picture itself (drag the point, turn the dial drawn on the thing) to controls beside it; constrain zoom and pan to the dimensions that matter.

**Why.** Direct manipulation minimises the actions between intention and effect and keeps the reader's attention on the thing rather than the panel; panning should be restricted to the dimension the data makes meaningful.

**Pattern.** Where a parameter has a natural location in the picture (an angle, a position, a length, a threshold line), make that the handle and drop the separate slider. Where the reader can select part of the behavior (a region of a trajectory, a range of time), let them measure and compare it in place. Constrain zoom and pan to the axis that carries meaning.

**Prevents.** A panel of sliders for values that are visibly on the picture; free pan and zoom that let the reader lose the data.

**Check.** Which controls could be handles on the picture instead? Can the reader pan or zoom into nothing?

Sources: `material-dataviz:243`, `material-dataviz:262`, `media-for-thinking:68`, `dynamic-pictures:75`

### progressive-disclosure

**Rule.** Reveal detail on demand, in layers, so the first view is clear and the deep view is reachable.

**Why.** A reader arrives at one of several depths; showing everything at once hides the important thing and forcing a single depth loses everyone else. Details gradually, perspective changeable, views linked.

**Pattern.** Design three depths: the glance (the shape, the headline), the read (the main picture with its controls), the dig (intermediate values, the calculation, the alternative representations). Each is reached from the one above by a gesture on the thing itself (hover, expand, click a number), never by leaving the page.

**Prevents.** A page with every intermediate value on screen; a page with none reachable.

**Check.** What does the reader see at a glance, on a read, and on a dig, and how do they move between the three?

Sources: `material-dataviz:243`, `google-dataviz:78`, `cdg-research-agenda:395`

### purposeful-motion

**Rule.** Use motion to express the connection between one state and the next, and for nothing else.

**Why.** Motion that carries a mark from its old value to its new one helps the reader keep track; decorative motion distracts and, worse, can misrepresent. Speed and responsiveness are themselves part of the design.

**Pattern.** When a control changes a value, animate the affected marks from old to new positions, briefly, and leave everything else still. Do not animate entrances for effect. Respond within the frame; a control that lags is a control the reader stops trusting.

**Prevents.** Marks that jump so the reader loses which is which; looping decoration; a laggy slider.

**Check.** Does every animation connect a before to an after the reader needs to track? Does anything move for no reason? Is the response instant?

Sources: `material-dataviz:277`, `google-dataviz:48`, `google-dataviz:58`

### widget-matches-the-choice

**Rule.** Pick each control by the kind of choice it offers: an action is a button, a two-state setting is a switch, a one-of-N setting is a segmented control or radio group, and a one-of-N view is a tab list.

**Why.** The widget tells the reader what kind of choice they face before they touch it. A row of buttons that behaves as one-of-N, or a pair of buttons that is really an on/off setting, makes the reader learn by clicking what the control could have shown, and assistive technology announces the wrong thing.

**Pattern.** Make a control table before building: for each choice, what it does (acts once, sets one of two values, sets one of N, switches the view), the widget that matches, and its states. Use the widget's own semantics (a switch role, a radio group, a tab list with its panels) rather than buttons with a pressed state. Use the same widget for the same kind of choice everywhere on the page.

**Prevents.** An exclusive set of options built as independent pressed buttons; an on/off setting built as two buttons; the same kind of choice drawn as a button in one place and a tab in another.

**Check.** For each control, what kind of choice is it, and does its widget say so? A DOM lint fails on a pressed-button group that always has exactly one pressed, and on a two-value pair that is not a switch or a radio group.

Sources: `material-dataviz:272`, `material-dataviz:243`, `google-dataviz:88`

### controls-hold-still

**Rule.** A control keeps its size and position in every state, and nothing the reader is watching moves or resizes because a control changed state, a panel opened or an answer was revealed.

**Why.** The reader's eye and pointer are on the control and the picture. When pressing a button makes it or its neighbors jump, the next click lands on the wrong thing and the motion reads as meaning; when opening a panel shrinks the stage, the change the reader was watching is lost in the reflow.

**Pattern.** Show state with color, border, fill or an icon in space reserved for it, never with a heavier font weight, added text or a prefix that widens the control. Size each control for its widest label in any state. Open panels and reveal answers in space that pushes the page rather than squeezing the stage, and keep the stage's box the same across views and phases. Check it by measuring boxes in every state, because a static screenshot of one state cannot show a jump between two.

**Prevents.** Buttons that grow when pressed and push their neighbors; a label that gains a word when changed; a panel that squeezes the picture the reader was watching.

**Check.** Press, release, focus and change every control, and open every panel: does any control, neighbor or stage box move? An invariant fails when a control's or a sibling's box moves more than 0.5 px between states, or when the stage's box changes across views and phases.

Sources: `google-dataviz:88`, `material-dataviz:278`, `material-dataviz:277`

### color-with-a-job

**Rule.** Every color does one of four jobs (distinguish, quantify, highlight, mean), highlights are rare, and nothing depends on color alone.

**Why.** Color used without a job becomes noise; too many highlights hinder focus; readers who do not see color differences need shape, texture or a label to carry the meaning.

**Pattern.** Assign each color a job and say it once. Use one highlight color, sparingly, for the thing the prose is talking about right now. Encode categories with shape as well as hue, quantities with position or length as well as lightness. Label marks directly where the chart is simple enough, and drop the legend only when every mark type carries its own label (`every-mark-is-named`).

**Prevents.** A rainbow of series; a highlight everywhere; meaning that vanishes in grayscale.

**Check.** Name the job of each color. Print the page in grayscale: is anything lost?

Sources: `material-dataviz:149`, `material-dataviz:163`, `material-dataviz:168`, `google-dataviz:68`

### every-mark-is-named

**Rule.** Every kind of mark on the screen has a visible name in the view where it appears, at all times, as a direct label or a key. A fix for collisions, a word budget or a concealed answer may move a name, never remove it.

**Why.** A box, a bar or a band the reader cannot name carries no meaning to them, however clear it is to the author. Direct labels serve simple figures and a key serves dense ones, but one of the two is always there; a key that disappears while the reader interacts leaves them decoding by experiment.

**Pattern.** List every mark type the figure draws (each shape, fill, line style and badge) and, for each, where its name is shown in every view and state. Label directly where the label fits; where it cannot fit, or where showing it would give away an answer the reader is asked to find, fall back to a key entry that names the mark without the answer, never to nothing. Keep the key visible while the reader interacts with the figure, including at phone width and with panels open. When a redesign removes a key, list which marks lose their name and where each one gets it back.

**Prevents.** A timeline whose bars and boxes the reader cannot name; a legend removed as clutter, or one that covers only some mark types; labels deleted to fix an overlap or hide an answer, with nothing in their place.

**Check.** List every mark type: where is each one named in this view, and in every state the reader can reach? An invariant in the page's test suite fails on any drawn mark class with no visible name in its view.

Sources: `material-dataviz:232`, `material-dataviz:169`, `material-dataviz:230`, `google-dataviz:38`

### clarity-of-focus

**Rule.** Every element on the page supports understanding of the reader's task; remove what does not.

**Why.** Cognitive load is spent on whatever is on the page; the data-ink ratio is a proxy for how much of the reader's attention goes to the data. Focus on the task and let everything else follow.

**Pattern.** State the one thing the reader is trying to understand on this screen. Remove gridlines, borders, chrome, decorative icons, and any control the argument does not use. Where a diagram has lines that do not carry the statement, they hinder the proof; delete them.

**Prevents.** A busy dashboard where the point is one line; controls kept because the library offered them.

**Check.** What is the reader trying to understand here, and what on the screen does not serve it?

Sources: `google-dataviz:68`, `learnable-programming:67`, `papert-beyond-the-cognitive:79`

### always-a-way-back

**Rule.** Keep the reader oriented: consistent treatments, a visible way back to the starting state, and structure the eye can follow.

**Why.** Consistency drives familiarity; a reader who has wandered into a strange state and cannot return stops exploring. Structure and hierarchy tell the reader where they are.

**Pattern.** One reset per interactive that restores the pre-set case; the same control for the same kind of parameter throughout; the same color for the same kind of thing; headings that name the rung the reader is on. Undo where the reader edits a simulation.

**Prevents.** A reader stuck in a state they cannot leave; controls that mean different things in different figures.

**Check.** From any state, how does the reader get back to the start? Are the same things drawn the same way everywhere?

Sources: `google-dataviz:88`, `google-dataviz:88`, `papert-microworlds:64`

### empty-state-shows-what-to-expect

**Rule.** When there is nothing to show yet, show what will appear and how to make it appear.

**Why.** An empty canvas is the moment the reader decides whether to engage; a good empty state is a moment of revelation about what the thing does.

**Pattern.** Never open an interactive blank. Pre-set it to a meaningful case so something is already on screen; if the reader must supply input, show a ghost of the result and the gesture that produces it.

**Prevents.** A canvas with nothing on it and a "click to start"; a form before a picture.

**Check.** Is anything blank when the page loads? Does the reader ever face a canvas with nothing to react to?

Sources: `material-dataviz:282`, `google-dataviz:48`, `learnable-programming:371`

### designed-at-phone-width

**Rule.** Design the phone layout in the brief, not after the build. At phone width the page never scrolls sideways, the first screen holds a control and the thing it changes, the watched stage fits in half the screen height, nothing scrolls inside it, panels push the page rather than squeeze the picture, and text in the figure stays legible.

**Why.** Many readers meet the page on a phone, where the picture, its key and its controls compete for a narrow screen. A layout adapted after the build shrinks the figure until its text cannot be read, or scrolls it inside itself so the reader loses the thing they were watching.

**Pattern.** Sketch the page at 390 px wide in the brief, beside the desktop sketch. Nothing is wider than the screen, so the page has no horizontal scroll. Put a control and the stage it changes in the first screen, with no hero, title card or header block above them. Keep the stage the reader watches at or under 50vh, with no scrolling inside it; put the key where it stays visible during interaction (above the figure on a phone); open panels below the stage so they push the page down rather than shrinking the picture; keep SVG text at 11 px or more and touch targets large enough to hit.

**Prevents.** A page that scrolls sideways; a header that pushes the interactive below the fold; a figure that shrinks to unreadable text on a phone; a stage that scrolls inside itself; a panel that squeezes the picture; a key pushed off screen while the reader interacts.

**Check.** Is there a 390 px sketch in the brief? At 390 px, is there no horizontal scroll, are a control and what it changes both in the first screen with nothing above them, is the stage at or under 50vh with no inner scroll, does every panel push the page, and is all figure text at least 11 px? An invariant in the page's test suite fails on any of these.

Sources: `material-dataviz:15`, `material-dataviz:230`, `material-dataviz:145`

## Layer D — The learning stance

### keep-the-challenge

**Rule.** Keep the part the reader has to work out; do not add the hint that removes it, however clearly it is asked for.

**Why.** Everyone likes hard, challenging things matched to them; taking the guts out of the learning to make it engaging leaves nothing. Feedback on educational things asks for the challenge to be removed, and obeying it produces "this is boring".

**Pattern.** State, for each section, what the reader is meant to work out for themselves (why the bundle scatters, where the approximation fails, which release angle is best). Provide the means to work it out (the controls, the step-down) and the question, not the answer. When testers ask for a hint that gives the answer, add a better question instead. Hide only the one consequence the question asks about, never the system's normal behavior, and never on the first case the reader meets.

**Prevents.** An explorable with a "show answer" button; a walkthrough that narrates every discovery before the reader can make it.

**Check.** What does the reader have to work out here that the page does not tell them? Has any hint removed it? Is anything hidden that the question does not ask about?

Sources: `papert-hard-fun:59`, `fraser-2013-11-12:63`, `fraser-2013-11-12:65`, `papert-hard-fun:55`

### errors-are-fixable

**Rule.** Treat a wrong state as something to study and fix, never as failure; make bugs interesting and recovery cheap.

**Why.** The question about a program is not whether it is right but whether it is fixable; learners who see errors as bad erase them and learn nothing, while learners who study the bug understand the system. Debugging is normal.

**Pattern.** Let the reader produce wrong results and keep them on screen beside right ones; give a way to see why (step down, show the state, play the object). Make undo and reset free. Where the simulation itself can be edited, treat the reader's broken version as a case to explore, not an error to clear.

**Prevents.** An error dialog; a state that resets itself when the reader "gets it wrong"; a page that only shows the right answer.

**Check.** Can the reader make a mess, see it, understand it and recover? Or is the wrong path blocked?

Sources: `mindstorms:4275`, `mindstorms:2840`, `papert-twenty-things:277`

### the-reader-takes-charge

**Rule.** Design so the reader can take charge of their own path: no two readers need follow the same one, and any fragment they grasp should let them work on the rest.

**Why.** People learn deepest when something makes them fall in love with a piece of knowledge, and it is a different piece for each; a fragment of understanding that lets a learner work is worth more than "full understanding" delivered.

**Pattern.** Provide more than one entry (the picture, the prose, the numbers, the code) and more than one thing to be caught by (a surprising region, a pattern, an anomaly). Do not gate later sections on earlier ones. Let a reader who half-understands still do something real with what they have.

**Prevents.** A single forced sequence; a page that requires everything before it lets the reader do anything.

**Check.** Where could a reader enter this page other than the top? What could a reader do with half of it?

Sources: `papert-microworlds:88`, `papert-microworlds:96`, `papert-microworlds:102`, `cdg-research-agenda:403`

### manipulate-intuition-do-not-override-it

**Rule.** When the simulation contradicts common sense, confront the intuition on its own terms and let the reader move it; never use the formal result to put the intuition down.

**Why.** Using formal reasoning to override intuition is one of the most destructive blocks to learning; the arguments that change minds mobilise the reader's own intuitions (thinner than silk, two bodies or one) rather than citing the equation.

**Pattern.** When a result surprises, do not print the formula. Find the simpler, linear or extreme case where the reader's intuition is right (the square earth), let them see it, then bridge to the surprising case by a sequence the intuition can follow (the octagon, the 1000-gon). Let the reader push the case that contradicts them and watch their own rule fail.

**Prevents.** "Counter-intuitively, the answer is 40 feet"; a page that expects the reader to accept the simulation against their sense.

**Check.** Where does the simulation contradict common sense, and what does the page do about it other than assert?

Sources: `mindstorms:5434`, `mindstorms:5466`, `mindstorms:5577`, `papert-epistemological-pluralism:193`

### ask-for-the-prediction-first

**Rule.** Before the reader moves a control, ask what they expect to happen, and build the first cases so the wrong mental models readers bring produce a visibly wrong prediction; ask, never lock the control on the answer.

**Why.** Readers arrive with wrong mental models that survive a correct explanation; students who had passed physics still answered the monkey-and-rock problem by conservation or by levers. A guess committed before the run turns the simulation's result into a test of the reader's own idea, and catching the misconception early is the win.

**Pattern.** Name the two or three wrong mental models a reader is likely to bring. After one case has played through with every output visible, move to a case where they predict differently from the real one, ask for the reader's prediction (a marker placed, a choice, a number) before the run, and keep the prediction on screen beside the result. Let a reader skip the question; do not hold the controls hostage to it.

**Prevents.** An explorable that only ever shows the right simulation, so a reader with a wrong one watches it and keeps theirs; a prediction gate that locks the page until the reader answers.

**Check.** What wrong mental models will readers bring, which case makes each one predict wrongly, and does the page ask for the prediction before showing the result?

Sources: `mindstorms:4938`, `communal-science-lab:305`, `ladder-of-abstraction:75`

### ask-what-people-can-do-with-it

**Rule.** Judge the explorable by what a reader can do with it in their situation, not by whether it "works"; design for likely use, not proper use.

**Why.** "Does it work?" makes the artifact the agent and reduces the reader and their context to a facilitating role. The same thing in two cultures becomes two different things; what a design gives up tells you its values.

**Pattern.** Write down who will meet this and where (a student before an exam, a colleague in a meeting, a reader on a phone), and what they will most likely do with it in the first minute. Design for that. When a trade-off is made (speed for accuracy, spectacle for fidelity), record what was given up and what it does to the reader's intuitions.

**Prevents.** An explorable evaluated by its feature list; a trade-off nobody wrote down.

**Check.** Who meets this, where, and what will they most likely do first? What did this design give up, and what does that cost the reader?

Sources: `papert-computer-criticism:155`, `papert-computer-criticism:223`, `papert-turtles-long-slow-trip:90`

### the-product-belongs-to-the-reader

**Rule.** Let the reader make something they can keep, show, and hand on: a snapshot, a variant, a simulation of their own.

**Why.** Learning goes best while consciously constructing a public entity; a product that belongs to the reader and to real life is what makes them want to talk about it, and an audience that must continue the work has to rebuild it, not admire it.

**Pattern.** Make the reader's state shareable as a link or a snapshot. Let them save a scenario with a name. Where the simulation is editable, let them export it. Where the argument is contested, let them publish their version beside the author's. A page that can be forked is a page that will be continued.

**Prevents.** An explorable whose every exploration evaporates on reload; a simulation the reader can adjust but never keep.

**Check.** What can the reader take away from this page, and could someone else pick it up where they left it?

Sources: `papert-situating-constructionism:59`, `mindstorms:6805`, `communal-science-lab:510`, `dynamic-pictures:103`

### more-than-one-way

**Rule.** Admit more than one way of knowing: the planner and the tinkerer, the observer and the one who gets inside; a page that only rewards one excludes the other.

**Why.** If you can only understand a thing one way you have not understood it; and the hard, distanced, planned approach is one epistemology, not the mature one. A medium that permits bricolage and closeness to the object is a port of entry for people the symbolic route shuts out.

**Pattern.** Offer both a way to plan (see the whole, set the parameters, read the formula) and a way to tinker (nudge one thing, see what happens, keep the good accident). Offer both a view from outside (the plot) and a way inside (be the object, follow one trajectory). Do not label either as the beginner's.

**Prevents.** A page that rewards only the reader who reads the formula first; a "correct" path that treats tinkering as immaturity.

**Check.** Can a reader who never reads the formula still understand this? Can a reader who never touches the controls?

Sources: `papert-mathematics-educations:221`, `papert-epistemological-pluralism:57`, `papert-epistemological-pluralism:219`, `papert-beyond-the-cognitive:59`
