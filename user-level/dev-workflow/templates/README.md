# Templates

Installed with the rules in `~/.claude/dev-workflow/templates/`. The workflow creates workspace files from them; nothing here is copied into a project repository except an OpenSpec change written after the example.

| Template | Created in | By |
|----------|------------|----|
| `project/approved-sources.md` | `~/.dev-workflow/<project>/approved-sources.md` | `/workflow-setup`, filled in by the developer |
| `project/lessons.md` | `~/.dev-workflow/<project>/lessons.md` | `/workflow-setup`; written by the continuous learning phase |
| `ticket/ticket.md` | `~/.dev-workflow/<project>/<ticket-id>/ticket.md` | Ticket intake |
| `ticket/record.md` | `.../<ticket-id>/record.md` | Workflow engine, step 1 |
| `ticket/refinement.md` | `.../<ticket-id>/refinement.md` | `/refine` |
| `ticket/impact-map.md` | `.../<ticket-id>/impact-map.md` | Research, when the Impact Map is active |
| `ticket/traceability.md` | `.../<ticket-id>/traceability.md` | Acceptance validation |
| `openspec-change/` | Reference only | Planning: the shape of `openspec/changes/<change-id>/` |

Every workspace template starts with a marker line, `<!-- dev-workflow:<kind> -->`. Keep it when creating a file (rule A-07): the guard hook uses it to keep workspace files out of repositories (rule N-01).
