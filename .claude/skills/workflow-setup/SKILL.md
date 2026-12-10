---
name: workflow-setup
description: Check the dev workflow install and create the current project's workspace (approved sources, lessons, domain). Once per machine and per project, or when the install is reported incomplete.
argument-hint: "[check]"
disable-model-invocation: true
---

# /workflow-setup

`$ARGUMENTS` = `check`: report only. Writes only in `~/.dev-workflow/<project>/`; never in the repo or `~/.claude/`; never overwrites (A-05).

## 1. Install check (ok / missing + fix from `INSTALL.md`)

- Rules: N-01 in context; else `~/.claude/dev-workflow/RULES.md` exists and `~/.claude/CLAUDE.md` has `@~/.claude/dev-workflow/RULES.md`.
- Templates: `~/.claude/dev-workflow/templates/project/` and `ticket/`.
- Skills/agents: `~/.claude/skills/workflow-engine/SKILL.md`, `~/.claude/agents/fact-finder.md`.
- Hook: `~/.claude/settings.json` has `workflow-guard.sh` under `PreToolUse` and `PostToolUse`; `bash ~/.claude/dev-workflow/hooks/test-guard.sh` all ok (temp folder only).
- Workspace access: absolute `~/.dev-workflow` path in `permissions.additionalDirectories`, or `--add-dir`.

Rules or templates missing → stop after the report.

## 2. Project

`<project>` = `git remote get-url origin` without host, `/` → `-` (`git@host:shop/web.git` → `shop-web`); no remote → folder name. Confirm with the developer. Existing workspace → create only what is missing.

## 3. Create (from `templates/project/`, marker kept)

`approved-sources.md` (project name filled), `lessons.md`, `domain/`, `domain/adr/`. List repo glossaries/ADRs as read-only inputs.

## 4. Approved sources

One question per row (registry, docs, other repos, ticket system, SonarQube). Write only the developer's answers; unanswered = *not approved*. No network lookups (N-02).

## 5. Report

Checked, created, missing, next step.
