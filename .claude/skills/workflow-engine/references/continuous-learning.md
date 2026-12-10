# Continuous learning

Store: `~/.dev-workflow/<project>/lessons.md` (template). Read at engine step 1 and at risk scoring; say which lessons apply. Claude Code's own memory and ECC Continuous Learning are not used for this.

When: after the MR is delivered, and after review feedback is validated. Not mid-run, not every task.

Keep: decisions and reasons; conventions confirmed by reviewers; recurring review remarks; developer corrections of the agent's approach; risk scores that proved wrong (Risk calibration table).
Skip: what code, git or docs already record; secrets and personal data (N-05); unvalidated assumptions; rejected feedback; one-off details.

1. Propose candidate lessons; save only what the developer confirms (record who).
2. One row each: ID L-xx, date, applies when, lesson, why, source, confirmed by. Copy to `history/` first (A-05).
3. Update rather than duplicate; obsolete lessons move to Retired with date and reason.
4. Lessons stay in their project; copying to another is the developer's call (N-10).
