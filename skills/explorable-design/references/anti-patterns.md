# Anti-patterns

The failures the sources name, each with the principle that prevents it.

- **Dumbing down on request.** Readers of educational things ask for the
  hint that removes the challenge; obeying produces "this is boring"
  (Fraser; Papert's hard fun). → `keep-the-challenge`.
- **Features as the point.** Judging by the feature list ("has sliders",
  "has live coding") rather than by the way of thinking the whole is
  designed around; immediate update is a prerequisite, not the feature
  (Learnable Programming; Computer Criticism's product review). →
  `clarity-of-focus`, `ask-what-people-can-do-with-it`.
- **Symbol first.** Opening with the formula and asking the reader to
  imagine what it means; using the formal result to override the reader's
  intuition (Kill Math; Mindstorms ch. 6). → `adapt-the-thing-to-the-human`,
  `manipulate-intuition-do-not-override-it`.
- **Hidden state.** A control whose effect is invisible; a mode the reader
  cannot see; values that live only in code (Learnable Programming). →
  `no-hidden-state`.
- **The sandbox.** Dropping the reader into a simulation with "figure it
  out yourself" (Explorable Explanations). → `the-author-holds-up-their-end`.
- **Any article with interactive pictures.** A lesson with widgets,
  mistaken for an argument whose simulation the reader can rebut (the 2024
  postscript). → `a-calculation-behind-every-number`.
- **Paper on a screen.** Using the dynamic medium to reproduce the static
  representation (CDG agenda; Mindstorms ch. 1; media before content). Its
  common form is several copies of one figure, each with its own state:
  before building, count the independent state roots, and more than one is
  a finding (practice-derived, not in the corpus). →
  `representation-is-the-understanding`, `one-world-for-novice-and-expert`.
- **Technocentrism.** Asking whether the explorable "works" as if it were
  the agent; evaluating it apart from who meets it and where (Computer
  Criticism). → `ask-what-people-can-do-with-it`.
- **Plotting the formula.** Drawing the picture from the closed-form
  answer so the reader can never catch the approximation; a tool whose
  arithmetic disagrees with the world's (Explorable Explanations; ExperLogo).
  → `simulate-the-actual-thing`.
- **A ladder that only goes up.** Abstractions with no way to step down to
  the case (Ladder of Abstraction). → `step-down-by-pointing`.
- **Stuck on the ground or in the clouds.** Only concrete cases with no
  overview, or only aggregates with no instance (Ladder). →
  `step-up-by-abstracting`, `concrete-before-abstract`.
- **Unlabeled sliders.** Adjustable numbers the reader must decode by
  experiment; the microwave with blank buttons (Learnable Programming). →
  `adjust-only-what-is-understood`, `notation-is-an-interface`.
- **The chart as decoration.** A truncated axis, a pie for change over
  time, motion for effect, color without a job (Google; Material). →
  `be-honest`, `purposeful-motion`, `color-with-a-job`.
- **Force-feeding the correct theory.** Presenting the right mental model before
  the reader has had a chance to hold a wrong one and see it fail
  (Mindstorms ch. 5, "Piaget backward"). → `simplest-thing-first-then-iterate`,
  `errors-are-fixable`.
- **One right way.** A page that rewards only the planner, or only the
  reader who reads the formula first; the concrete treated as a stage to
  grow out of (Epistemological Pluralism). → `more-than-one-way`.
- **Chopped by level.** A beginner version and an expert version that
  share nothing (Microworlds). → `one-world-for-novice-and-expert`.
- **Hidden in the live region.** Prose cut to a word budget until the key,
  the sentence saying what problem the reader has, or the reason behind a
  result survives only in an `aria-live` region or a tooltip, where the
  sighted reader never sees it (practice-derived, not in the corpus). →
  `reads-as-normal-text`, `every-mark-is-named`.
- **The disappearing exploration.** State that vanishes on reload; nothing
  the reader can keep or hand on (Dynamic Pictures; the communal lab). →
  `the-product-belongs-to-the-reader`.
