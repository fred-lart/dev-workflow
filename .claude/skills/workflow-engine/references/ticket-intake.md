# Ticket intake

Source, first that works:
1. A ticket tool listed in `approved-sources.md` (e.g. `glab issue view <id>`, approved internal MCP). Read only.
2. Text in the arguments.
3. Ask the developer to paste it. Never fetch an unlisted or public system.

Snapshot to `<ticket-id>/ticket.md` (template): ID, title, source, date; description and criteria as written, masked (N-05), with AC IDs in order; linked items by name only. Ticket changed later: copy the old snapshot to `history/`, report changed criteria.

Ticket ID: the system's key; else a short kebab-case slug confirmed by the developer (names the workspace folder and the OpenSpec change).

Criteria: feature without criteria → draft them, mark *drafted by agent*, confirm before planning (raises uncertainty). Bug: expected behavior + neighbors still work. Task: behavior unchanged + what must change.
