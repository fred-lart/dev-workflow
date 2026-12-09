# Templates

Nothing here is copied into a project's repository except an OpenSpec change written from the example.

| Template | Copy to | Purpose |
|----------|---------|---------|
| [`approved-sources.md`](approved-sources.md) | `~/.dev-workflow/<project>/approved-sources.md` | The only sources `search-first`, the fact finder and ticket intake may use |
| [`ticket-workspace/`](ticket-workspace/) | `~/.dev-workflow/<project>/<ticket-id>/` (the workflow creates these files; the templates show their shape) | `ticket.md`, `record.md`, `refinement.md`, `impact-map.md`, `traceability.md` |
| [`openspec-change/`](openspec-change/) | Reference only | A complete example of the committed artifact, `openspec/changes/<change-id>/` |
| [`claude-settings.local.json`](claude-settings.local.json) | `<project>/.claude/settings.local.json` (not committed: check it is git-ignored) | Permission rules that back up the workflow's rules |

## Permission rules

Instructions can be ignored; permission rules are enforced by Claude Code. Rules are evaluated **deny, then ask, then allow**, and the first match wins, so an `ask` rule here also overrides a broader `allow` elsewhere.

Before use, replace the `additionalDirectories` placeholder with the absolute path of the project's workspace (whether `~` is expanded there is not documented; use an absolute path, or start Claude Code with `--add-dir`).

| Rule | Backs up |
|------|----------|
| `deny` `WebSearch` | No public search |
| `deny` `Edit(/**/refinement.md)` and the other workflow file names | Workflow artifacts are never written into the repository. `/` anchors at the project root in project settings, so the same files in the local workspace stay writable |
| `deny` `Read(/**/.env)`, `Read(/**/.env.*)` | Secrets stay out of the conversation (also blocks `.env.example`; allow it explicitly if needed) |
| `deny` force pushes | No history rewriting by the agent |
| `ask` package installs, `npx`, `dlx`, `bunx`, `npm audit` | No dependency or download without human approval; `npm audit` only through the internal registry. Projects that run tests through `npx` will see a prompt for each run: add a precise `allow` rule only if the developer accepts it, keeping in mind `ask` is checked first |
| `ask` `curl`, `wget` | No external data transfer without approval |
| `ask` `git push`, `glab mr create/note/update`, `glab issue create/update/note/close`, `glab api` | Nothing is posted or pushed without the developer seeing it |

**Not covered by these rules**:

- Writes through the shell (`echo > file`, scripts) are not caught by `Edit` rules; "commit only the OpenSpec change, the code and the tests" still relies on the workflow's instructions and on the developer's review of the commit.
- MCP servers: deny the ones that are not approved by name (`mcp__<server>`); a global `mcp__*` deny would also block the approved ones, because deny wins.
- Network restrictions independent of Claude Code (proxy, firewall) are still needed for the confidentiality policy.

Syntax checked against the Claude Code permissions documentation on 2026-12-09; not yet tried in the enterprise environment.
