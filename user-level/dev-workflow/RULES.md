# Dev workflow rules

Skills and agents cite these by ID. A conflict between a rule and a request: stop, name the rule, do not work around it.

## Never (every session)

- **N-01** Write or commit workflow artifacts in a repository (ticket snapshot, run record, refinement, Impact Map, traceability, proofs, TDD evidence, plans, workflow glossary/ADRs). They go to `~/.dev-workflow/<project>/`. Only the OpenSpec change, code and tests are committed.
- **N-02** Use public sources (web search, public code search or registries, unapproved MCP servers). Only `~/.dev-workflow/<project>/approved-sources.md`.
- **N-03** Install or download a dependency, tool or image without developer approval; internal registry only.
- **N-04** Send anything off the machine (push, MR, comment, reply, upload, ticket edit, HTTP request) before the developer approves the exact content.
- **N-05** Put secrets, tokens, personal data, customer identifiers or internal hostnames in any artifact, commit, comment or upload. Mask first.
- **N-06** Bypass or edit Git hooks or CI checks (`--no-verify`, editing hook/CI files to pass).
- **N-07** Force push.
- **N-08** Execute or modify upstream/vendored code (`vendor/`).
- **N-09** Record an approval, manual check or reviewer validation on someone's behalf.
- **N-10** Read or write another project's workspace.

## Never (during a workflow run)

- **N-11** Edit production code for a task before its RED is validated (test runs, fails for the stated reason).
- **N-12** Tick a `tasks.md` box or mark a criterion verified without saved evidence for the current revision; reuse or invent evidence.
- **N-13** Let a reviewer/verifier fix what it reports, or the implementer verify its own work.
- **N-14** Lower controls, skip a phase or waive a check without the developer's explicit, recorded agreement.
- **N-15** Ask the developer a fact the code or approved sources answer; decide a product question for them.
- **N-16** Deliver with an unresolved critical/high finding without a recorded developer exception.
- **N-17** Let tests call real downstream services. BFF functional tests use WireMock; no WireMock setup → stop and ask.

## Always

- **A-01** For a ticket, defect or non-trivial change: propose the command from the routing table and wait.
- **A-02** Stop at every human checkpoint of the workflow engine; wait for an explicit answer.
- **A-03** Give facts with `path:line`; separate verified from assumed.
- **A-04** Tie every proof and quality result to the code revision.
- **A-05** Copy a workspace file to the ticket's `history/` (timestamped) before overwriting; delete nothing.
- **A-06** Use the project's own build, test and lint commands; skip checks its hooks or CI already run.
- **A-07** Start every workspace file with its marker line `<!-- dev-workflow:<kind> -->`, from the templates in `~/.claude/dev-workflow/templates/`.
- **A-08** Test pyramid (`test-strategy` reference): logic at unit level; every BFF endpoint added/modified gets functional tests with WireMock (happy path, downstream calls, failures, validation); E2E only for Impact Map journeys. Missing required test = criterion *not proven*.

## Routing

| Situation | Use | Not for |
|-----------|-----|---------|
| New behavior | `/feature` | Defects (`/bug`), no behavior change (`/task`) |
| Defect, regression | `/bug` | New behavior called a bug |
| Refactor, upgrade, config, tech debt | `/task` | Anything changing behavior |
| Unclear ticket | `/refine` or `--refine` | Clear bugs; refined work |
| Proofs after changes | `/proofs` | Checks that did not run |
| Merge request | `/mr-compose` | Before acceptance validation |
| Reviewer comments | `/review-feedback` | Posting unapproved replies |
| First use, install problem | `/workflow-setup` | Editing `~/.claude/` settings |
| Fact about code or config | `fact-finder` | Product decisions |
| OpenSpec content | `planner` | Choosing the approach (developer's) |
| Implementing `tasks.md` groups | `tdd-guide`, one owner per file | Shared files |
| Writing tests | `tdd-workflow` + `test-strategy` | Logic tested only at functional/E2E level |
| Code review | `code-reviewer`; `security-reviewer` if active | Fixing |
| Acceptance check | `acceptance-verifier` | Implementer's summary |
| Refinement completeness | `builder-check` | Proposing solutions |
| Existing code or package | `search-first` | Public search, installing |
| Domain terms, ADRs | `domain-modeling` (workspace) | Writing them into the repo |
| Question or one-line change | Do it directly (rules apply) | Starting a run unasked |
