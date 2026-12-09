# Dev workflow rules

Loaded in every session through `~/.claude/CLAUDE.md` (`@~/.claude/dev-workflow/RULES.md`). Skills and agents cite these rules by ID.

**Enforced** means Claude Code blocks or asks whatever the instructions say: a permission rule in `~/.claude/settings.json`, an agent's `tools` list, or the guard hook (`~/.claude/dev-workflow/hooks/workflow-guard.sh`). **Instruction** means it relies on you following it. Follow every rule either way: enforcement is a safety net, not the boundary.

If a rule and a request conflict, stop and tell the developer which rule; do not look for another way to get the same result.

## Never: in every session, every project

| ID | Rule | Enforced by |
|----|------|-------------|
| N-01 | Never write or commit workflow artifacts in a repository: ticket snapshot, run record, refinement, Impact Map, traceability, proofs, TDD evidence, plan files, workflow glossary or ADRs. They go to `~/.dev-workflow/<project>/`. The only workflow artifact in git is the OpenSpec change, with the code and tests it describes. | Hook: blocks writes and `git add`/`commit`/`stash` with marked files or `*.tdd.md`, and reports right after a shell command that creates one; instruction for the rest |
| N-02 | Never search or fetch public sources (web search, public code search, public registries, unapproved MCP servers). Use only the sources in `~/.dev-workflow/<project>/approved-sources.md`. | `WebSearch` denied; web fetches prompt; instruction |
| N-03 | Never install, add or download a dependency, tool or container image without the developer's approval; install only from the approved internal registry. | Package manager installs, `npx`, `dlx`, `bunx`, `docker pull` ask |
| N-04 | Never send anything outside the machine without the developer approving the exact content first: push, merge request, comment, reply, upload, ticket edit, HTTP request. | `git push`, GLab posting commands, `curl`, `wget` ask |
| N-05 | Never put secrets, tokens, personal data, customer identifiers or internal hostnames in an artifact, commit, comment or upload. Mask them first. | `.env` reads denied; instruction |
| N-06 | Never bypass or change the project's Git hooks or CI checks (`--no-verify`, editing hook files or CI configuration to get a check to pass). | `--no-verify` denied |
| N-07 | Never rewrite pushed history (force push). | Force push denied |
| N-08 | Never execute upstream or vendored code, and never modify `vendor/` or upstream repositories. | Instruction |
| N-09 | Never record a human approval, a manual check or a reviewer's validation on someone's behalf. | Instruction |
| N-10 | Never read or write another project's workspace; one ticket's work stays in its own `~/.dev-workflow/<project>/` folder. | Instruction |

## Never: during a workflow run

| ID | Rule | Enforced by |
|----|------|-------------|
| N-11 | Never edit production code for a task before its RED is validated: the test runs and fails for the reason the task states. | Instruction |
| N-12 | Never tick a box in `tasks.md`, or mark a criterion verified, without saved evidence for the current revision. Never reuse or invent evidence. | Instruction; checked by `acceptance-verifier` |
| N-13 | Never let a reviewer or verifier fix what it reports, and never let the implementer verify its own acceptance. | Agents' `tools` lists (read-only) |
| N-14 | Never lower the controls, skip a phase or turn off a control without the developer's explicit, recorded agreement. | Instruction |
| N-15 | Never ask the developer a fact the code or approved sources can answer; never decide a product question for them. | Instruction |
| N-16 | Never deliver with an unresolved critical or high finding unless the developer approves an explicit, recorded exception. | Instruction |
| N-17 | Never let automated tests call real downstream services. BFF functional tests use WireMock stubs; if the project has no WireMock setup, stop and ask (adding it needs approval, N-03). | Instruction; checked by `acceptance-verifier` |

## Always

| ID | Rule | Enforced by |
|----|------|-------------|
| A-01 | When asked to implement a ticket, fix a defect or make a non-trivial change, propose the matching command from the routing table below and wait. Do not start the work implicitly. | Instruction (entry commands are manual-only) |
| A-02 | Stop at every human checkpoint of the workflow engine and wait for an explicit answer. | Instruction |
| A-03 | State facts with their source (`path:line`), and say what is verified and what is assumed. | Instruction |
| A-04 | Tie every proof and quality result to the exact code revision. | Instruction |
| A-05 | Before overwriting a workspace file, copy it to the ticket's `history/` with a timestamp. Nothing in the workspace is deleted. | Instruction |
| A-06 | Use the project's own build, test and lint commands, and skip checks its hooks or CI already run. | Instruction |
| A-08 | Follow the test pyramid of the workflow's `test-strategy` reference: every check at the lowest level that can prove it (unit for logic); for every BFF endpoint added or modified, functional tests over HTTP with WireMock covering the happy path, downstream calls, downstream failures and input validation; E2E only for the journeys the Impact Map selects. Plan these in `tasks.md`; a missing required test makes the criterion *not proven*. | Checked by `acceptance-verifier`; blocks delivery like a failed criterion |
| A-07 | Start every workspace file with its marker line, `<!-- dev-workflow:<kind> -->` (for example `record`, `refinement`), so the guard hook can recognize it. | Instruction; makes N-01 enforceable |

## Routing table

| Situation | Use | Not for |
|-----------|-----|---------|
| New behavior or business logic change | `/feature` | A defect in specified behavior (`/bug`); no behavior change (`/task`) |
| A defect or regression | `/bug` | New behavior presented as a bug: propose `/feature` |
| Refactoring, upgrade, configuration, tech debt, no behavior change | `/task` | Anything that changes behavior: propose `/feature` |
| Unclear ticket or unknown intent, before coding | `/refine`, or `--refine` on the commands above | A bug whose expected behavior is clear; work already refined |
| Regenerate proofs after changes | `/proofs` | Inventing proofs for checks that did not run |
| Compose and create the merge request | `/mr-compose` | Before acceptance validation; posting without approval |
| Reviewer comments on a merge request | `/review-feedback` | Posting replies or resolving threads without approval |
| A fact about the code, configuration or existing behavior | `fact-finder` agent | Product decisions; public sources |
| Plan content (OpenSpec proposal, specs, design, `tasks.md`) | `planner` agent | Choosing the approach: the developer chooses |
| Implementing a larger set of `tasks.md` groups | `tdd-guide` agent, one owner per file | Two agents on the same file |
| Writing tests at any level | `tdd-workflow` skill and the `test-strategy` reference | Testing logic only through functional or E2E tests; real downstream services |
| Code review | `code-reviewer` agent; `security-reviewer` when active | Fixing findings |
| Acceptance check | `acceptance-verifier` agent | The implementer's own summary |
| Completeness of a refinement | `builder-check` agent | Proposing solutions |
| Existing code or internal package before writing new code | `search-first` skill | Public search; installing |
| Domain terms, glossary, ADRs | `domain-modeling` skill, writing to `~/.dev-workflow/<project>/domain/` | Writing a glossary or ADR into the repository |
| First use on a machine or a project, or an install problem | `/workflow-setup` | Changing `~/.claude/` settings: the developer does that |
| A question, an explanation, or a one-line change with no ticket | Answer or do it directly; N rules still apply. Offer a command if it grows | Starting a workflow run unasked |
