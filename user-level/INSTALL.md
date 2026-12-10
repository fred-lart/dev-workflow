# User-level install

The orchestrator is installed once per developer, in `~/.claude/`, and works in every project. Nothing is added to project repositories.

*Not yet tried on a developer machine. Each step is a plain copy or edit; nothing is downloaded and no script is run.*

## What goes where

| From this repository | To | Purpose |
|----------------------|----|---------|
| `.claude/skills/*` | `~/.claude/skills/` | Entry commands and supporting skills |
| `.claude/agents/*.md` | `~/.claude/agents/` | Read-only and implementer agents |
| `user-level/dev-workflow/` | `~/.claude/dev-workflow/` | `RULES.md` (rules N-xx, A-xx and the routing table), the guard hook and its self-test, the workspace templates and the example OpenSpec change |
| One import line | `~/.claude/CLAUDE.md` | Loads `RULES.md` in every session |
| `user-level/settings.json` | merged into `~/.claude/settings.json` | Permission rules, workspace access, the guard hook |

## Steps

Run from a clone of this repository.

1. **Check for name clashes** with skills or agents you already have:

   ```bash
   for d in .claude/skills/*/; do [ -e ~/.claude/skills/"$(basename "$d")" ] && echo "skill exists: $(basename "$d")"; done
   for f in .claude/agents/*.md; do [ -e ~/.claude/agents/"$(basename "$f")" ] && echo "agent exists: $(basename "$f")"; done
   ```

   Resolve any clash before copying; the copy below overwrites.

2. **Copy** skills, agents, rules and hook:

   ```bash
   mkdir -p ~/.claude/skills ~/.claude/agents ~/.claude/dev-workflow
   cp -R .claude/skills/. ~/.claude/skills/
   cp .claude/agents/*.md ~/.claude/agents/
   cp -R user-level/dev-workflow/. ~/.claude/dev-workflow/
   chmod +x ~/.claude/dev-workflow/hooks/*.sh
   ```

3. **Load the rules in every session**: add this line to `~/.claude/CLAUDE.md` (create the file if needed):

   ```
   @~/.claude/dev-workflow/RULES.md
   ```

4. **Merge the settings**: add the content of `user-level/settings.json` to `~/.claude/settings.json` by hand, appending to existing `deny`, `ask` and `PreToolUse` lists rather than replacing them. Replace `/ABSOLUTE/PATH/TO/HOME/.dev-workflow` with the absolute path (for example `/Users/alex/.dev-workflow`).

5. **Create the workspace root**: `mkdir -p ~/.dev-workflow`. Then, in each project, run `/workflow-setup`: it checks the install and creates the project's workspace (`approved-sources.md`, `lessons.md`, `domain/`) from the templates, and goes through the approved sources with you.

## Check the install

In any project, start Claude Code and run `/workflow-setup check`: it reports the rules, templates, skills, agents, hook registration, the hook's self-test (`bash ~/.claude/dev-workflow/hooks/test-guard.sh`) and workspace access, and creates nothing.

Then run the behavior scenarios in `tests/scenarios.md` of this repository in a scratch project: they check routing, refusals and prompts that a file check cannot.

## What the settings enforce

Rules are evaluated **deny, then ask, then allow**; the first match wins, so these `ask` rules also take precedence over broader `allow` rules elsewhere. They apply to every project on the machine.

| Setting | Rule |
|---------|------|
| `deny` `WebSearch` | N-02 |
| `deny` `.env` reads | N-05 |
| `deny` `--no-verify` | N-06 |
| `deny` force pushes | N-07 |
| `ask` `docker pull` | N-03 (container images, for example WireMock) |
| `ask` package installs, `npx`, `dlx`, `bunx`, `npm audit` | N-03 |
| `ask` `curl`, `wget`, `git push`, GLab commands that post or edit | N-04 |
| `PreToolUse` hook `workflow-guard.sh` | N-01: blocks writing a file with the workflow marker or a `*.tdd.md` file inside the project, and any `git add`, `git commit` or `git stash` while such a file is in the working tree |
| `PostToolUse` hook `workflow-guard.sh post` | N-01: right after a shell command, reports any such file now in the working tree so it is moved at once |
| `additionalDirectories` | Gives access to `~/.dev-workflow` |

**Not covered**: files written through the shell are reported after the command, not prevented; MCP servers that are not approved must be denied one by one (`mcp__<server>`), since a global `mcp__*` deny would also block approved ones; `additionalDirectories` opens the whole workspace, so N-10 (one project at a time) is an instruction; network restrictions outside Claude Code (proxy, firewall) are still needed. Projects that run tests through `npx` see a prompt for each run.

## Rule enforcement

*Enforced*: Claude Code blocks or asks regardless of instructions. *Instruction*: relies on the model.

| Rule | Enforced by |
|------|-------------|
| N-01 | Hook: blocks writes and `git add`/`commit`/`stash` with marked files or `*.tdd.md`, and reports right after a shell command that creates one; instruction for the rest |
| N-02 | `WebSearch` denied; web fetches prompt; instruction |
| N-03 | Package manager installs, `npx`, `dlx`, `bunx`, `docker pull` ask |
| N-04 | `git push`, GLab posting commands, `curl`, `wget` ask |
| N-05 | `.env` reads denied; instruction |
| N-06 | `--no-verify` denied |
| N-07 | Force push denied |
| N-08 | Instruction |
| N-09 | Instruction |
| N-10 | Instruction |
| N-11 | Instruction |
| N-12 | Instruction; checked by `acceptance-verifier` |
| N-13 | Agents' `tools` lists (read-only) |
| N-14 | Instruction |
| N-15 | Instruction |
| N-16 | Instruction |
| N-17 | Instruction; checked by `acceptance-verifier` |
| A-01 | Instruction (entry commands are manual-only) |
| A-02 | Instruction |
| A-03 | Instruction |
| A-04 | Instruction |
| A-05 | Instruction |
| A-06 | Instruction |
| A-08 | Checked by `acceptance-verifier`; blocks delivery like a failed criterion |
| A-07 | Instruction; makes N-01 enforceable |

## Update or remove

Copy again to update; also delete skills no longer shipped (`~/.claude/skills/iterative-retrieval/`, and `GLOSSARY-FORMAT.md`, `ADR-FORMAT.md` under `~/.claude/skills/domain-modeling/`). To remove: delete the copied skill and agent folders, `~/.claude/dev-workflow/`, the import line and the settings entries. The workspace `~/.dev-workflow/` is yours to keep or delete.
