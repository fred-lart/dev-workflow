---
name: domain-modeling
description: Sharpen the project's domain language while designing; record terms and ADRs in the local workspace (~/.dev-workflow/<project>/domain/), never in the repository (N-01).
---

# domain-modeling

*Condensed from Matt Pocock's `domain-modeling` (MIT); see `vendor/mattpocock/PATCHES.md`.*

Files: `~/.dev-workflow/<project>/domain/GLOSSARY.md` (or `GLOSSARY-MAP.md` + one glossary per context) and `domain/adr/NNNN-slug.md`, created lazily, marker line first (A-07). Repo glossaries/ADRs: read, never edit. Infer the context from the map; unclear → ask. No sensitive data (N-05).

## While designing

- Term conflicts with the glossary → call it out at once.
- Fuzzy or overloaded term → propose a canonical one.
- Invent concrete edge scenarios to force boundaries between concepts.
- Statement contradicts the code → show where.
- Term resolved → update the glossary now, not later.

## Glossary format

```md
# {Context}
{One or two sentences: what the context is.}

## Language
**Order**:
A request by a **Customer** to buy items.
_Avoid_: Purchase, transaction
```

One or two sentences per term, what it *is*; pick one word, list the others under `_Avoid_`; bold other glossary terms; project-specific concepts only (no general programming terms, no implementation details); group under subheadings when clusters emerge. Map format: contexts with links and one line each, then relationships (`**Ordering → Billing**: …`).

## ADRs

Offer one only if all three hold: hard to reverse; surprising without context; a real trade-off. Typical: architectural shape, integration patterns, lock-in technology, boundaries and explicit no's, deliberate deviations, constraints not visible in code, non-obvious rejected alternatives.

```md
# {Short decision title}
{1–3 sentences: context, decision, why.}
```

Optional: Considered Options, Consequences, only when they add value. Number = highest existing + 1. Decision superseded: write a new ADR citing the old approach in Considered Options; move the old one to `domain/adr/history/`.
