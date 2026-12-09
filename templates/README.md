# Templates

Nothing here is copied into a project's repository except an OpenSpec change written from the example.

| Template | Copy to | Purpose |
|----------|---------|---------|
| [`approved-sources.md`](approved-sources.md) | `~/.dev-workflow/<project>/approved-sources.md` | The only sources `search-first`, the fact finder and ticket intake may use |
| [`ticket-workspace/`](ticket-workspace/) | `~/.dev-workflow/<project>/<ticket-id>/` (the workflow creates these files; the templates show their shape) | `ticket.md`, `record.md`, `refinement.md`, `impact-map.md`, `traceability.md` |
| [`openspec-change/`](openspec-change/) | Reference only | A complete example of the committed artifact, `openspec/changes/<change-id>/` |

Workspace files start with a marker line, `<!-- dev-workflow:<kind> -->` (rule A-07), so the guard hook can keep them out of repositories (rule N-01).

Permission rules, the guard hook and the rules file are installed at user level: see [`user-level/INSTALL.md`](../user-level/INSTALL.md).
