---
name: refine
description: Refine a ticket before implementation through a structured interview that settles requirements, sharpens acceptance criteria and logs every decision, then checks completeness with an independent read.
argument-hint: "[--light|--standard|--full] <ticket id, link or description>"
disable-model-invocation: true
---

# /refine

*From Matt Pocock's `grill-with-docs` and Superpowers' `brainstorming` (MIT); see `vendor/mattpocock/PATCHES.md`, `vendor/superpowers/PATCHES.md`.*

Arguments: `$ARGUMENTS`. Optional: runs only when the developer asks (`/refine`, `--refine`, or accepting the offer). Settles **what**; **how** is chosen in planning. Rules: engine and `RULES.md`.

## 1. Read first

1. Ticket via [ticket intake](../workflow-engine/references/ticket-intake.md); AC IDs.
2. Read what it points to, the code involved, workspace `domain/` glossary and ADRs, any repo glossary/ADRs (read only), `lessons.md`, until you can explain how it works today and what changes. Approved sources only (N-02).
3. Never ask what the ticket, code or earlier decisions answer (N-15); never reopen a decision.
4. `<ticket-id>/refinement.md` from the template; existing one → copy to `history/` (A-05), continue from it.

## 2. Opening play-back (~200 words)

The ticket in your words (what, for whom, why); what you found; what could change the request (constraint, conflict, existing feature, cheaper path); invite corrections. Why unknown → end with one open why-question, no options, no recommendation. Keep questions open until the why is known.

## 3. Rounds

Design tree: goal → each AC → decisions (behavior, edge cases, concept boundaries, data, errors, permissions, non-functional, out of scope). Frontier = decisions whose prerequisites are settled.

- Ask the whole frontier per round, numbered, each with the AC it affects and your recommended answer, worded so "yes" accepts it. Build on their last answers; say what an answer would change when not obvious. Dependent questions wait for a later round.

```
❓ **Q1** · AC-02 — **<title>**: <question>

➡️ <recommended answer>
```

- When a criterion or area is settled, play it back in a short paragraph: their words as theirs, your fill-ins as *your proposal + reason*; ask what is wrong or missing.

## 4. Facts vs decisions

Facts (code, behavior, data, config): look them up or use `fact-finder`; state with `path:line` (A-03); not found → say so and ask. Decisions (what the product should do): ask and wait.

## 5. Language (`domain-modeling`)

Flag glossary conflicts; propose canonical terms for fuzzy ones; invent edge scenarios to force boundaries; show code that contradicts statements. Update `domain/GLOSSARY.md` in the workspace as terms resolve (terms only). Offer a workspace ADR only if hard to reverse + surprising + real trade-off. Never edit repo docs (N-01); no sensitive data (N-05).

## 6. Decision log (after each round, in `refinement.md`)

| ID | Question | Decision | Decided by | Affects | Lands in |
|----|----------|----------|------------|---------|----------|
| D-01 | Q1 | *exact answer* | developer | AC-02 | AC-02 text |

Copy numbers, orderings, limits and "must not" word for word. Decided by: developer, someone named by them, or *agent* (always marked). Lands in: AC (→ requirement), out of scope, design, glossary or ADR (→ restated in the OpenSpec change if it shapes it). A decision changing an AC updates it with *(changed by D-xx)*.

`refinement.md` sections: goal and why; refined ACs; out of scope (D-xx); decision log; facts with sources; open questions (owner, what it blocks); agent calls to check; domain docs changed.

## 7. Done

Frontier empty: every branch visited, every fact looked up. A question only others can answer may be parked with an owner if it blocks nothing in scope.

1. **Builder check** (standard, full): tell the developer you may come back once; give `builder-check` the path and the builder's role. Sort its questions: already answered (write it in) / minor (decide, log as *agent*, list under agent calls) / theirs (ask in one message, most important first, log answers).
2. **Paper trail**: every D-xx in `refinement.md`, new terms in the glossary, ADR files exist, nothing written in the repo. Fix gaps.
3. Summarize criteria, out of scope, parked questions, agent calls; ask for confirmation (A-02); record it in `record.md`.

After: draft a ticket update for the developer to post (never post, N-04). Re-score risk. Planning restates every shaping decision word for word in the OpenSpec change.

| Preset | Depth |
|--------|-------|
| `--light` | Play-back, one or two rounds on unclear points, no builder check |
| `--standard` | Play-back, full tree, play-backs, builder check |
| `--full` | Standard + non-functional needs and edge-case scenarios |
