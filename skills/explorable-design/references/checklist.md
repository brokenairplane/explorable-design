# Review checklist

One question per principle, in the order a build meets them.
Generated from `principles.yaml`; each item names the principle whose `check` it is.

## Before any widget: the mental model and the variables

- [ ] Name one thing the reader can see here that they could not see on paper. If there is none, why is this interactive? (`representation-is-the-understanding`)
- [ ] Which representation is this built on: the one in the textbook, or the one an expert draws on a napkin? (`reify-the-hidden-representation`)
- [ ] Could someone become fluent with this interface and still not understand the principle? If yes, the principle is not in the interface. (`reify-the-deep-principle`)
- [ ] Point at each quantity: can the reader see how big it is and what it does, without translating a symbol? (`adapt-the-thing-to-the-human`)
- [ ] What is the object here, and can the reader be it? What does it know, and what can it be told? (`object-to-think-with`)
- [ ] Cover the legend and the prose: can the reader still tell what every number and control means? (`notation-is-an-interface`)
- [ ] Which controls change the rules, which change the input, and which move through time? Is any of the three missing? (`name-the-anatomy`)
- [ ] Pick a number in the argument: can the reader see how it was computed, change what it depends on, and see the argument change? (`a-calculation-behind-every-number`)
- [ ] What is the simplest version of this, and does the reader meet it first? What is the one thing that changes next? (`simplest-thing-first-then-iterate`)
- [ ] What can a newcomer do in the first minute, and what would still reward an expert an hour in, on the same page? (`one-world-for-novice-and-expert`)
- [ ] What is deliberately not in this world? What is there to discover inside it? Can the reader get back to the start in one gesture? (`bounded-rich-safe`)
- [ ] List the nouns in the explanation: which have no visible thing on the page? (`thingify-the-invisible`)
- [ ] Can the reader work out what the simulation will do by imagining being the object? Is that the same rule the code runs? (`identity-and-metaphor`)

## Laying out the ladder

- [ ] Can the reader name what each control changes from the first screen alone, before touching anything? Does the first case play through with every output visible? An invariant fails on any "?" or neutral placeholder in the first scenario's first paint. (`concrete-before-abstract`)
- [ ] Can the reader stop time, run it backwards and jump to a moment? Is there a number in the rules the reader cannot change? (`control-before-abstract`)
- [ ] For each control, is there a view that shows all its values at once? Is there more than one? (`step-up-by-abstracting`)
- [ ] Pick any mark in any abstract view: can the reader get from it to the concrete case it stands for, in one gesture? (`step-down-by-pointing`)
- [ ] Quote the visible sentence that tells a newcomer what problem they have. For each interactive: what question in the prose does it answer, what is it pre-set to, and what is the reader told to notice? Judgment-only: owned by the first-read lines that open the stage 5 review. (`the-author-holds-up-their-end`)
- [ ] For each concept introduced: what did the reader try to do just before that needed it? (`use-before-getting-it`)
- [ ] What is the one idea this section adds, and the one control or view that carries it? (`mind-size-bites`)
- [ ] Where the page gives an answer, does it show the space the answer sits in, and can the reader see the cases around it? (`a-swept-plot-not-a-number`)

## Building the interface

- [ ] Move one control: how many views change? Are they visible at the same time? (`multiple-representations-move-together`)
- [ ] For the main result, can the reader see the values it was computed from, and what it is being compared to? (`show-the-data-and-the-comparisons`)
- [ ] Do anything: did something visible change? Is there a setting whose current value is not on screen? (`no-hidden-state`)
- [ ] Can the reader see the state at any step, and the whole process at once? (`show-the-steps`)
- [ ] Where does each pixel come from: a run of the simulation, or a formula about the simulation? Could the reader discover the formula is approximate? (`simulate-the-actual-thing`)
- [ ] Read the page without touching it: is the explanation complete? Is anything shouting? A word budget is a cap, never a ratchet, and excludes the key and the stakes sentence; an invariant fails when either is missing from the visible page. (`reads-as-normal-text`)
- [ ] For each adjustable value: where, before this point, did the reader learn what it is? (`adjust-only-what-is-understood`)
- [ ] Which controls could be handles on the picture instead? Can the reader pan or zoom into nothing? (`direct-manipulation-on-the-picture`)
- [ ] What does the reader see at a glance, on a read, and on a dig, and how do they move between the three? (`progressive-disclosure`)
- [ ] Does every animation connect a before to an after the reader needs to track? Does anything move for no reason? Is the response instant? (`purposeful-motion`)
- [ ] For each control, what kind of choice is it, and does its widget say so? A DOM lint fails on a pressed-button group that always has exactly one pressed, and on a two-value pair that is not a switch or a radio group. (`widget-matches-the-choice`)
- [ ] Press, release, focus and change every control, and open every panel: does any control, neighbor or stage box move? An invariant fails when a control's or a sibling's box moves more than 0.5 px between states, or when the stage's box changes across views and phases. (`controls-hold-still`)
- [ ] Name the job of each color. Print the page in grayscale: is anything lost? (`color-with-a-job`)
- [ ] List every mark type: where is each one named in this view, and in every state the reader can reach? An invariant in the page's test suite fails on any drawn mark class with no visible name in its view. (`every-mark-is-named`)
- [ ] From any state, how does the reader get back to the start? Are the same things drawn the same way everywhere? (`always-a-way-back`)
- [ ] Is anything blank when the page loads? Does the reader ever face a canvas with nothing to react to? (`empty-state-shows-what-to-expect`)

## At phone width

- [ ] Is there a 390 px sketch in the brief? At 390 px, is there no horizontal scroll, are a control and what it changes both in the first screen with nothing above them, is the stage at or under 50vh with no inner scroll, does every panel push the page, and is all figure text at least 11 px? An invariant in the page's test suite fails on any of these. (`designed-at-phone-width`)

## Keeping the challenge and the reader

- [ ] What does the reader have to work out here that the page does not tell them? Has any hint removed it? Is anything hidden that the question does not ask about? (`keep-the-challenge`)
- [ ] Can the reader make a mess, see it, understand it and recover? Or is the wrong path blocked? (`errors-are-fixable`)
- [ ] Where could a reader enter this page other than the top? What could a reader do with half of it? (`the-reader-takes-charge`)
- [ ] Where does the simulation contradict common sense, and what does the page do about it other than assert? (`manipulate-intuition-do-not-override-it`)
- [ ] What wrong mental models will readers bring, which case makes each one predict wrongly, and does the page ask for the prediction before showing the result? (`ask-for-the-prediction-first`)
- [ ] What can the reader take away from this page, and could someone else pick it up where they left it? (`the-product-belongs-to-the-reader`)
- [ ] Can a reader who never reads the formula still understand this? Can a reader who never touches the controls? (`more-than-one-way`)

## Reviewing what was built

- [ ] Do bars start at zero, do compared views share a scale, does any motion imply something the data does not say, and is the data sourced? (`be-honest`)
- [ ] What is the reader trying to understand here, and what on the screen does not serve it? (`clarity-of-focus`)
- [ ] Who meets this, where, and what will they most likely do first? What did this design give up, and what does that cost the reader? (`ask-what-people-can-do-with-it`)
