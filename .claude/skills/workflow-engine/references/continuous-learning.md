# Phase: Continuous learning

*Lessons are kept in one file per project, `~/.dev-workflow/<project>/lessons.md` (created by `/workflow-setup` from `~/.claude/dev-workflow/templates/project/lessons.md`): local, per project, readable by the developer, and read back at the start of every run (engine, step 1) and at risk scoring. ECC Continuous Learning is not installed; Claude Code's own memory is not used for workflow lessons, so they stay in the workspace with everything else.*

## When

At the end of a relevant workflow: after the merge request is delivered, and after review feedback has been processed and validated. Do not save mid-workflow, and do not save on every task.

## What to retain

- Technical decisions and the reason behind them
- Project conventions confirmed by reviewers
- Reusable best practices and recurring review remarks
- Corrections the developer made to the agent's approach
- Calibration of risk scoring and control activation when they proved wrong

## What not to retain

- Anything the code, git history or the repository docs already record
- Secrets, credentials and personal data
- Unvalidated assumptions, or feedback from comments that were not accepted
- Details only useful to the current task

## Rules

1. **Consolidate explicitly**: summarize candidate lessons, show them to the developer, and save only what they confirm. Record who confirmed it.
2. **Write in `lessons.md`**: one row per lesson (ID `L-xx`, date, *applies when*, lesson, why, source ticket or merge request, confirmed by). Copy the file to the ticket's `history/` before changing it (A-05).
3. **Prefer updating** an existing lesson to adding a near-duplicate. A lesson that no longer holds moves to **Retired** with the date and reason; nothing is deleted.
4. **Risk calibration**: when the controls proved too heavy or too light, add a row to the **Risk calibration** table (ticket, score given, score it should have had, why). Risk scoring reads it.
5. **Scope by project**: lessons belong to one project. Copying one to another project is the developer's explicit decision, without confidential content (N-10).
6. **No sensitive data** in lessons (N-05).
7. **Keep the cause**: the *why* and *applies when* columns let a later run judge whether the lesson still holds.

## Reading lessons back

At the start of a run, read `lessons.md`, pick the lessons whose *applies when* matches this ticket, and say which ones you are applying and how. Do not apply a lesson silently, and do not apply a retired one.
