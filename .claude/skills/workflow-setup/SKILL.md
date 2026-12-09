---
name: workflow-setup
description: Check the dev workflow install and set up the local workspace for the current project (approved sources, lessons, domain folder). Run once per machine and once per project, or when a workflow command reports the install is incomplete.
argument-hint: "[check]"
disable-model-invocation: true
---

# /workflow-setup

Arguments: `$ARGUMENTS` (`check`: report only, create nothing).

Writes only in `~/.dev-workflow/<project>/` (or `$DEV_WORKFLOW_HOME/<project>/`). Never writes in the repository or in `~/.claude/`; never overwrites a file (A-05).

## 1. Check the install

Report each line as ok or missing, with the fix from `INSTALL.md` in the orchestrator repository:

| Check | How |
|-------|-----|
| Rules loaded | Rule N-01 is in your context. If not: `~/.claude/dev-workflow/RULES.md` exists, and `~/.claude/CLAUDE.md` contains `@~/.claude/dev-workflow/RULES.md` |
| Templates | `~/.claude/dev-workflow/templates/` holds `project/` and `ticket/` |
| Skills and agents | `~/.claude/skills/workflow-engine/SKILL.md` and `~/.claude/agents/fact-finder.md` exist |
| Hook registered | `~/.claude/settings.json` mentions `workflow-guard.sh` under both `PreToolUse` and `PostToolUse` |
| Hook works | Run `bash ~/.claude/dev-workflow/hooks/test-guard.sh` (it works in a temporary folder and deletes it); every line is `ok` |
| Workspace access | `~/.claude/settings.json` lists the absolute path of `~/.dev-workflow` in `permissions.additionalDirectories`, or the session was started with `--add-dir` |

If the rules or the templates are missing, stop after the report: the workflow cannot run safely.

## 2. Identify the project

- `<project>`: the path of `git remote get-url origin` with the host removed and `/` replaced by `-` (`git@gitlab.example:shop/web.git` -> `shop-web`); without a remote, the repository folder name. Show it and let the developer change it.
- If `~/.dev-workflow/<project>/` already exists, report what is there and create only what is missing.

## 3. Create the project workspace

From `~/.claude/dev-workflow/templates/project/`, keeping the marker line (A-07):

| Create | From |
|--------|------|
| `~/.dev-workflow/<project>/approved-sources.md` | `approved-sources.md`, with `<project>` filled in |
| `~/.dev-workflow/<project>/lessons.md` | `lessons.md` |
| `~/.dev-workflow/<project>/domain/` and `domain/adr/` | Empty folders |

If the repository already has a glossary or ADRs, list them: they are read as input, never copied or edited.

## 4. Fill in the approved sources with the developer

Go through the rows of `approved-sources.md` one question at a time: internal registry, internal documentation, other repositories, ticket system, SonarQube. Write only what the developer says; leave a row as *not approved* when they have no answer. Do not look anything up on the network to fill it in (N-02).

## 5. Report

What was checked, what was created, what is still missing, and the next step (for example: "run `/feature <ticket>`").
