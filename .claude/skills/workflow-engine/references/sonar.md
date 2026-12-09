# Sonar results

*The Sonar gate is always active: 100% of new testable lines and conditions, exceptions documented. This page says where the numbers come from. The exact API calls must be verified against the enterprise SonarQube version.*

## Sources, in order

1. **The project's CI pipeline**: if the merge request pipeline runs a Sonar analysis, use its result (quality gate status and new-code measures) for the pushed revision. This is the authoritative result.
2. **The internal SonarQube server**, read only, when it is listed in `approved-sources.md` with an access method approved for the developer:
   - quality gate: `api/qualitygates/project_status` for the project and the merge request (pull request) analysis;
   - new-code measures: `api/measures/component` with `new_coverage`, `new_line_coverage`, `new_branch_coverage`, `new_uncovered_lines`, `new_uncovered_conditions`;
   - uncovered lines and conditions per file, to point at what is missing.
3. **Local estimate before pushing**: the project's own coverage report (LCOV, Cobertura, JaCoCo, ...) restricted to the lines changed in the diff. Label it **local estimate, not the Sonar gate**: Sonar's exclusions and condition counting can differ.

Never send code to an external analysis service (N-04) that the project does not already use, and never run a Sonar scanner against a server that is not approved.

## Reporting

- Record the source, the revision and the measures in `record.md`, and put them in the evidence pack and the merge request's quality gates section.
- If no Sonar result is available yet (no pipeline run), say so and give the local estimate; the gate is confirmed when the pipeline result arrives.
- Each uncovered line or condition left on purpose is listed with its justification, for the developer to approve as a recorded exception.
