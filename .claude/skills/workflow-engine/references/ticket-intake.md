# Ticket intake

*Used by `/feature`, `/bug`, `/task` and `/refine` at step 1. Defines where the ticket comes from and what is kept of it.*

## Where the ticket is read from

In this order, stopping at the first that works:

1. **A ticket tool listed in `approved-sources.md`**, when the argument is a ticket ID or link and the project lists how to read it (for example a GitLab issue through GLab: `glab issue view <id>`, or an approved internal MCP server for the ticket system). Read only; never edit or comment on the ticket.
2. **The text in the arguments**, when the developer pasted the ticket or described the work.
3. **Ask the developer to paste it**, when the ID points to a system that is not listed as approved. Do not try another way to reach it.

A ticket link to a public or unlisted system is not fetched.

## What is kept

Save a snapshot in the local workspace, `~/.dev-workflow/<project>/<ticket-id>/ticket.md`, created from `~/.claude/dev-workflow/templates/ticket/ticket.md`:

- the ticket ID, title, where it was read from, and when;
- the description and acceptance criteria as written, with stable IDs added (AC-01, AC-02, ...) in the order they appear;
- linked tickets and attachments by name only.

Mask secrets, personal data and customer identifiers before saving. If the ticket changes later, copy the old snapshot to `history/` before saving the new one, and tell the developer which criteria changed.

## Ticket ID

- Use the ticket system's key (`PROJ-123`, `#456`) when there is one.
- Otherwise derive a short kebab-case slug from the description and confirm it with the developer. It names the workspace folder and, prefixed or not as the project prefers, the OpenSpec change.

## Acceptance criteria

- No written criteria in a **feature** ticket: draft them from the description, mark them *drafted by agent*, and confirm them with the developer before planning. This raises uncertainty in the risk score.
- **Bug**: the criteria are the expected behavior, plus "neighboring cases still work".
- **Task**: the criterion is "behavior is unchanged", plus what the ticket says must change.
