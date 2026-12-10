# Sonar results

Gate: 100% of new lines and conditions. Sources, in order:
1. The MR pipeline's Sonar analysis for the pushed revision (authoritative).
2. The internal SonarQube server, if in `approved-sources.md`, read only: `api/qualitygates/project_status`, `api/measures/component` with `new_coverage`, `new_line_coverage`, `new_branch_coverage`, `new_uncovered_lines`, `new_uncovered_conditions` (verify against the server version).
3. Local estimate: the project's LCOV reports (webapp and BFF) restricted to changed lines, labeled *local estimate, not the Sonar gate*.

Never send code to an analysis service the project does not already use, nor scan against an unapproved server (N-04). Record source, revision and measures in `record.md`; list each intentional gap with its justification for approval.
