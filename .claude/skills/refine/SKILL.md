---
name: refine
description: Refine a ticket before implementation with a structured interview that settles requirements, sharpens acceptance criteria, records every decision and keeps the glossary and ADRs up to date, then checks completeness with an independent read. Use before /feature, or on its own to prepare a ticket.
argument-hint: "[--light|--standard|--full] <ticket id, link or description>"
disable-model-invocation: true
---

# /refine — Ticket refinement

Built from Matt Pocock's `grill-with-docs` (the `grilling` method and `domain-modeling`), made self-contained, with three practices from Superpowers' `brainstorming`: the opening play-back, play-back as you go, and the builder check. Origin and changes: `vendor/mattpocock/PATCHES.md` and `vendor/superpowers/PATCHES.md`.

Arguments: `$ARGUMENTS`

**Optional.** Refinement runs only when the developer wants it: by calling `/refine`, by passing `--refine` to `/feature`, `/bug` or `/task`, or by accepting the offer. It is never forced by a preset.

Follow the rules of the [workflow engine](../workflow-engine/SKILL.md). Refinement settles **what** to build; **how** is chosen later, in the approaches step of planning, and both end up in the OpenSpec change.

## 1. Look before you ask

1. **Ticket**: retrieve it as [ticket intake](../workflow-engine/references/ticket-intake.md) describes. Collect its acceptance criteria and give each a stable identifier (AC-01, AC-02, ...).
2. **Context**: read what the ticket points to, the code involved, the project's glossary and ADRs in the local workspace (`~/.dev-workflow/<project>/domain/`), and any glossary or ADRs already in the repository (read only). Keep reading until you can explain how the relevant parts work today and what the change would touch. Approved internal sources only.
3. **Never ask** what the ticket, the code or earlier decisions already answer, and never reopen what is already decided.
4. **Refinement file**: open `refinement.md` (created from `~/.claude/dev-workflow/templates/ticket/refinement.md`, marker line kept) in the developer's local workspace, `~/.dev-workflow/<project>/<ticket-id>/` (outside the repository; see the engine, section 5). If one exists from an earlier session, copy it to `history/` with a timestamp before changing it, then continue from it.

## 2. Open with a play-back

The first message, about 200 words:

- **The ticket in your own words**: what is wanted, for whom, and why, as far as the ticket says.
- **What you found**: how the relevant parts work today and what the change would touch.
- **What could change the request**: a constraint, a conflict, an existing feature, a cheaper path. Say it plainly.
- One line inviting corrections.
- **If the ticket does not say why**: end with one open question about the why, in the developer's terms, with no options and no recommended answer. Suggested answers steer; their own words carry the intent.

Until the why is known, keep questions open (no options, no recommendation). Once it is known, switch to the rounds below.

## 3. Interview in rounds

Build the **design tree**: the ticket's goal is the root, each acceptance criterion is a node, and the decisions hanging off them are branches (behavior, edge cases, boundaries between concepts, data, errors, permissions, non-functional needs, out of scope).

The **frontier** is every decision whose prerequisites are settled: the questions you can ask now without guessing answers you have not heard yet.

- Ask the whole frontier in one round. Number each question, name the criterion or node it affects, and give your recommended answer.
- Word each question so that "yes" accepts your recommendation.
- Build questions on the developer's last answers or on what you found: probe a consequence or a case they may have missed. Say what the answer would change when that is not obvious.
- Wait for the answers, then recompute the frontier and ask the next round.
- A question that depends on another question still open in this round belongs to a later round.

```
❓ **Q1** · AC-02 — **<question title>**: <question body, possibly with options>

➡️ <recommended answer>

---

❓ **Q2** · out of scope — **<question title>**: <question body>

➡️ <recommended answer>
```

### Play back as you go

When a part is settled well enough to describe (one criterion, or one area such as permissions), describe it back in a short paragraph before moving on:

- what the developer said goes in as theirs;
- anything you filled in goes in as **your proposal, with your reason**: a default they never heard is one they could not reject;
- end by asking what is wrong or missing.

Play-backs and rounds alternate until the tree is covered.

## 4. Facts are yours, decisions are the user's

- **Facts** (what the code does, existing behavior, data, configuration): never ask the user for something you can look up. Look it up yourself, or hand it to the `fact-finder` agent (read-only: `Read`, `Grep`, `Glob`; no shell, no web) with a fresh context. Approved internal sources only, as the `search-first` skill defines them; never public sources. State each fact with its source (`path:line`).
- If a fact cannot be found in approved sources, say so and ask; do not guess.
- **Decisions** (what the product should do): put each to the user and wait.

## 5. Sharpen the language

Apply the [domain-modeling](../domain-modeling/SKILL.md) discipline during the interview:

- **Conflicts with the glossary**: call them out at once.
- **Fuzzy terms**: propose a precise canonical term.
- **Concrete scenarios**: invent cases that probe the edges and force a precise boundary between concepts.
- **Code contradictions**: when the user's statement disagrees with the code, show where.
- **Glossary**: update the local glossary (`~/.dev-workflow/<project>/domain/GLOSSARY.md`) the moment a term is resolved, in the [glossary format](../domain-modeling/GLOSSARY-FORMAT.md). Terms only: no implementation details, no spec. Never edit a glossary in the repository.
- **ADRs**: offer one only when the decision is hard to reverse, surprising without context and the result of a real trade-off ([ADR format](../domain-modeling/ADR-FORMAT.md)); write it in `~/.dev-workflow/<project>/domain/adr/`.
- **Confidentiality**: no secrets, personal data or customer-identifying details in the glossary or ADRs.

## 6. Record every decision

Nothing decided lives only in the conversation. After each round, append to the decision log in `refinement.md`:

| ID | Question | Decision | Decided by | Affects | Lands in |
|----|----------|----------|------------|---------|----------|
| D-01 | Q1 | *exact answer* | developer | AC-02 | AC-02 text |
| D-02 | Builder check | *my call: ...* | agent (minor) | AC-04 | AC-04 text |

- Keep precise answers word for word: numbers, orderings, limits, negative requirements ("must not ..."). Never soften them.
- *Decided by* is the developer, someone named through the developer, or *agent* for a call you made; your calls are always marked as such.
- *Lands in* is where the decision ends up: an acceptance criterion (then a requirement in the OpenSpec change), out of scope, the OpenSpec design, or the local glossary or an ADR (then restated in the OpenSpec change if it shapes it).
- When a decision changes a criterion, update the criterion and note the change with its decision ID.

## 7. Refinement file

`~/.dev-workflow/<project>/<ticket-id>/refinement.md` (never committed):

1. **Goal and why**: one or two sentences, in the developer's terms.
2. **Acceptance criteria**: refined, with stable IDs; changes marked *(added / changed / removed by D-xx)*.
3. **Out of scope**: explicit exclusions, each with its decision ID.
4. **Decision log**: the table above.
5. **Facts**: each fact found, with its source.
6. **Open questions**: parked questions, each with an owner and what it blocks.
7. **Agent calls to check**: the decisions marked *agent*, listed for the developer to review.
8. **Domain docs changed**: local glossary terms added or changed; local ADRs written.

## 8. Done

The interview is done when the frontier is empty: every branch visited, every fact looked up, nothing silently assumed. A question only someone else can answer may be **parked** with an owner, if it does not block the criteria in scope.

1. **Builder check** *(standard and full)*: give the path of `refinement.md` and the builder's role to the `builder-check` agent (read-only, fresh context). Tell the developer a reviewer reads it first and you may come back once with a few questions. Sort what it asks into:
   - **answered already** by the conversation or the code: put the answer in the file;
   - **minor**: a sensible builder could settle it without changing what gets built; decide it, log it as *agent*, and list it under "Agent calls to check";
   - **theirs**: only the developer can answer it and the answer changes what gets built.

   Ask the "theirs" pile in one message, most important first, and log the answers. This is the only extra round the check produces.
2. **Check the paper trail**: `refinement.md` exists and holds every decision ID; each new term is in the local glossary; each ADR file exists in the local `domain/adr/`; nothing was written into the repository. Report what was written; write what is missing.
3. **Summarize**: refined criteria, out of scope, parked questions, and the agent calls to check.
4. **Ask the user to confirm** a shared understanding. Do not continue until they do; record the confirmation in the run record.

## 9. After refinement

- **Ticket system**: prepare a draft update of the ticket (refined criteria, out of scope, parked questions) for the user to post. Never post or edit the ticket yourself.
- **Workflow**: re-score the risk (uncertainty usually drops). Planning then lays out the approaches for the developer to pick and writes the OpenSpec change. Every decision from the log that shapes the change is restated there word for word, because the refinement file stays on the developer's machine and reviewers never see it.

## Depth

| Preset | Depth |
|--------|-------|
| `--light` | Opening play-back, then one or two rounds on the unclear points only; no builder check |
| `--standard` | Opening play-back, full tree over the acceptance criteria, play-backs, builder check |
| `--full` | As standard, plus non-functional needs (performance, security, data, migration, compatibility) and edge-case scenarios |
