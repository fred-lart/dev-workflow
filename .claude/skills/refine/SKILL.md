---
name: refine
description: Refine a ticket before implementation with a structured interview (design tree, rounds of numbered questions with recommended answers) that settles requirements, sharpens acceptance criteria, records every decision and keeps the glossary and ADRs up to date. Use before /feature, or on its own to prepare a ticket.
argument-hint: "[--light|--standard|--full] <ticket id, link or description>"
disable-model-invocation: true
---

# /refine — Ticket refinement

Core of Matt Pocock's `grill-with-docs` (the `grilling` method plus `domain-modeling`), made self-contained and adapted to this workflow. Origin and changes: `vendor/mattpocock/PATCHES.md`.

Arguments: `$ARGUMENTS`

Follow the invariants of the [workflow engine](../workflow-engine/SKILL.md). Without a preset, run at the depth the ticket needs (see Depth).

## 1. Set up

1. **Ticket**: retrieve it. Collect its acceptance criteria and give each a stable identifier (AC-01, AC-02, ...). If there are none, draft them as the first questions.
2. **Domain docs**: read `GLOSSARY-MAP.md` or `GLOSSARY.md` and `docs/adr/` if they exist.
3. **Design tree**: the ticket's goal is the root. Each acceptance criterion is a node. The decisions hanging off them are branches: behavior, edge cases, boundaries between concepts, data, errors, permissions, non-functional needs, what is out of scope.
4. **Refinement file**: open `.workflow/<ticket-id>/refinement.md` (structure in section 6).

## 2. Interview in rounds

The **frontier** is every decision whose prerequisites are settled: the questions you can ask now without guessing answers you have not heard yet.

- Ask the whole frontier in one round. Number each question, name the criterion or node it affects, and give your recommended answer.
- Word each question so that "yes" accepts your recommendation.
- Wait for the answers. Then recompute the frontier and ask the next round.
- A question that depends on another question still open in this round belongs to a later round.

```
❓ **Q1** · AC-02 — **<question title>**: <question body, possibly with options>

➡️ <recommended answer>

---

❓ **Q2** · out of scope — **<question title>**: <question body>

➡️ <recommended answer>
```

## 3. Facts are yours, decisions are the user's

- **Facts** (what the code does, existing behavior, data, configuration): never ask the user for something you can look up. Look it up yourself, or hand it to a read-only agent (tools: `Read`, `Grep`, `Glob`) with a fresh context. Search approved internal sources only, as the `search-first` skill defines them; never public sources. State each fact with its source (`path:line`).
- If a fact cannot be found in approved sources, say so and ask; do not guess.
- **Decisions** (what the product should do): put each to the user and wait.

## 4. Sharpen the language

Apply the [domain-modeling](../domain-modeling/SKILL.md) discipline during the interview:

- **Conflicts with the glossary**: call them out at once. "The glossary defines *cancellation* as X, you seem to mean Y. Which is it?"
- **Fuzzy terms**: propose a precise canonical term.
- **Concrete scenarios**: invent cases that probe the edges and force a precise boundary between concepts.
- **Code contradictions**: when the user's statement disagrees with the code, show where.
- **Glossary**: update it the moment a term is resolved, in the [glossary format](../domain-modeling/GLOSSARY-FORMAT.md). It holds terms only: no implementation details, no spec.
- **ADRs**: offer one only when the decision is hard to reverse, surprising without context and the result of a real trade-off. Use the [ADR format](../domain-modeling/ADR-FORMAT.md).
- **Confidentiality**: no secrets, personal data or customer-identifying details in the glossary or ADRs.

## 5. Record every decision

Nothing decided lives only in the conversation. After each round, append to the decision log in `refinement.md`:

| ID | Question | Decision | Decided by | Affects | Lands in |
|----|----------|----------|------------|---------|----------|
| D-01 | Q1 | *exact answer* | developer | AC-02 | AC-02 text |
| D-02 | Q4 | *exact answer* | product owner (via developer) | AC-03, AC-05 | ADR-0007 |

- Keep precise answers word for word: numbers, orderings, limits, negative requirements ("must not ..."). Never soften them into vaguer prose.
- *Lands in* is where the decision now lives: an acceptance criterion, the out-of-scope list, the glossary, an ADR, or "spec" for the OpenSpec step.
- When a decision changes a criterion, update the criterion and note the change with its decision ID.

## 6. Refinement file

`.workflow/<ticket-id>/refinement.md`:

1. **Goal**: one or two sentences.
2. **Acceptance criteria**: the refined list with stable IDs; changes marked *(added / changed / removed by D-xx)*.
3. **Out of scope**: explicit exclusions, each with its decision ID.
4. **Decision log**: the table above.
5. **Facts**: each fact found, with its source.
6. **Open questions**: parked questions, each with an owner and what it blocks.
7. **Domain docs changed**: glossary terms added or changed; ADRs written.

## 7. Done

Refinement is done when the frontier is empty: every branch visited, every fact looked up, nothing silently assumed. A question that only someone else can answer may be **parked** with an owner, if it does not block the criteria in scope.

Then:

1. **Check the paper trail**: confirm that `refinement.md` exists and holds every decision ID, that each new glossary term is in the glossary file, and that each ADR file exists. Report what was written. If anything is missing, write it now.
2. **Summarize**: refined criteria, out of scope, parked questions.
3. **Ask the user to confirm** a shared understanding. Do not continue until they do; record the confirmation in the run record.

## 8. After refinement

- **Ticket system**: prepare a draft update of the ticket (refined criteria, out of scope, parked questions) for the user to post. Never post or edit the ticket yourself.
- **Workflow**: re-score the risk (uncertainty usually drops). OpenSpec formalization starts from `refinement.md`. Planning then lays out the approaches (how to build it) for the developer to pick, and maps each AC-xx to its tests. Refinement settles *what*; it does not choose *how*.

## Depth

| Preset | Depth |
|--------|-------|
| `--light` | One or two rounds on the unclear points only |
| `--standard` | Full tree over the acceptance criteria |
| `--full` | Full tree including non-functional needs (performance, security, data, migration, compatibility) and edge-case scenarios |
