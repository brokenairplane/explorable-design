# Explorable Design

A Claude Code skill for designing, building and reviewing **explorables**:
explanations where the reader interacts with a concept rather than passively learning.
Simply put, "learning through play" ([Explorable Explanations](https://explorabl.es/) 
by [Nicky Case](https://github.com/ncase) et al.)
The skill runs when you ask Claude to explain a system, algorithm, simulation,
mechanism or quantitative argument interactively, or to evaluate opportunities for
improvement with existing explorables.

This work is distilled from my own work and inspired by fellow creators listed in the [Examples](skills/explorable-design/references/examples.md).

## Install

```
claude plugin marketplace add brokenairplane/explorable-design
claude plugin install explorable-design@brokenairplane
```

Not using Claude Code? Two downloads are rebuilt from `main` on every change:

- **Claude (claude.ai or the desktop app):** download
  [explorable-design.zip](https://github.com/brokenairplane/explorable-design/releases/latest/download/explorable-design.zip)
  and upload it under Customize > Skills.
- **ChatGPT, Gemini or any chat:** download
  [explorable-design.md](https://github.com/brokenairplane/explorable-design/releases/latest/download/explorable-design.md),
  the whole skill in one file, attach it to a chat and say "Follow the skill in this file".

## What it does

The skill walks Claude through five stages, each pointing at a reference
file in `skills/explorable-design/references/`:

1. **Name the mental model** and the object the reader acts on, before any widget.
2. **Lay out the ladder:** one concrete case first, then one control at a
   time, then views over every value of a control, each stepping back down
   to a single case.
3. **Build:** by default a single self-contained HTML file, with every view
   computed by running the simulation.
4. **Keep the challenge:** say what the reader has to work out, and do not
   answer it for them.
5. **Review** against the checklist and the anti-patterns.

## Example prompts

- "Make me one HTML page that explains compound interest to 15-year-olds."
- "Review this SIR epidemic explainer before I ship it."
- "Help people get an intuition for how a hash table resizes."

## References

| File | Contents |
|---|---|
| `principles.md` | 44 principles: rule, why, pattern, failure prevented, check |
| `checklist.md` | the review checklist, in stage order |
| `patterns.md` | construction patterns (reactive sentence, time scrubber, step down by pointing, linked views) |
| `anti-patterns.md` | named failures to look for |
| `examples.md` | published explorables to point at |

Each principle cites `source-id:line` locators into the source corpus the
catalog was built from. That corpus is copyrighted text and is not part of
this plugin.
