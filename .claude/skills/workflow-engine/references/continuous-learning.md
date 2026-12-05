# Phase: Continuous learning

*Skeleton. Uses Claude Code's native memory only. ECC Continuous Learning is not installed in the initial version; reassess it only if native memory proves insufficient.*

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

1. **Consolidate explicitly**: summarize candidate lessons, show them to the developer, and save only what is confirmed.
2. **Prefer updating** an existing note to creating a duplicate.
3. **Scope by project**: every note belongs to one project. Sharing across projects is local and explicit, and never discloses one project's confidential content to another without authorization.
4. **Keep it local**: nothing leaves the approved local storage.
5. **Keep the cause**: store the reason and the situation where it applies, so a later session can judge whether it still holds.
