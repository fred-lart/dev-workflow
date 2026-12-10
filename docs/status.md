# Project status

Living summary of the orchestrator project: policy, component decisions, backlog and status. The workflow itself is described in the [README](../README.md).

## Objective

An adaptive, semi-autonomous development orchestrator on top of Claude Code, combining selected ECC components, Matt Pocock's skills, OpenSpec and GitLab, covering the lifecycle from ticket to human review feedback with enterprise-grade confidentiality, quality, test coverage and performance. Upstream repositories are never modified; a custom orchestration layer wraps selected, audited components.

## Security and confidentiality policy

- Perform static audits of upstream code without executing it.
- Install ECC components selectively; vendor them pinned with checksums; never install the full plugin.
- No automatic public searches; search approved internal resources only.
- Human approval before introducing any external dependency; install only from the internal registry.
- `npm audit` only through approved internal infrastructure.
- Approved local executables only; no unauthorized automatic package downloads (no `npx -y`, no `@latest`).
- Least-privilege permissions for agents; reviewers read-only and independent from implementers.
- Enforce network restrictions independently of agent instructions.
- Prevent unauthorized external data transfers; keep relevant logs local.
- Support centralized local multiproject storage without cross-project disclosure.
- Preserve existing project Git hooks; avoid redundant quality checks.
- No systematic Bash command logging in the initial version.
- No ECC Tools GitHub App; no unapproved external MCP servers.

## Component decisions

From the [ECC static audit](audit/ecc-static-audit.md), revision `4adeee6`.

| Component | Decision | State |
|-----------|----------|-------|
| `iterative-retrieval` | Merge into `search-first` | Pinned, not deployed |
| `search-first` | Rewrite for internal sources | Vendored, rewritten |
| `planner` agent | Retain; the engine supplies the plan format | Vendored, condensed rewrite |
| `tdd-workflow`, `tdd-guide` | Retain with our coverage gate | Vendored, patched |
| `code-reviewer`, `security-reviewer` | Retain without shell access | Vendored, patched |
| ECC Orchestrate | Not used; our workflow engine orchestrates | — |
| GateGuard | Retain with hardening, after a full read | Not extracted |
| Commit quality hook | Retain where it does not duplicate project checks | Not extracted |
| Sequential Thinking | Pinned from the internal registry, local STDIO, logs local | Not installed |
| Bash command logging | Keep unregistered | — |
| ECC Continuous Learning, observation hook | Excluded; native Claude Code memory instead | — |
| ECC Tools GitHub App, other MCP servers | Excluded | — |
| Superpowers `brainstorming` | Statically audited ([audit](audit/superpowers-brainstorming-audit.md)); approaches, opening play-back, play-back as you go and builder check retained; plugin not installed | Adapted into planning and `/refine` |
| OpenSpec | Accepted by the project owner; format checked against v2.3.0 | The reviewable artifact: one self-sufficient change per ticket, written after the approach is chosen; CLI validation if approved locally |
| Matt Pocock's `grill-with-docs` | Statically audited ([audit](audit/mattpocock-skills-audit.md)); method retained | `domain-modeling` vendored, condensed into one file; `refine` written from `grilling` + `domain-modeling` |

## Backlog

**Done**

- [x] Workflow described (README)
- [x] Adaptive selection: work types, risk scoring, control resolution, presets
- [x] Engine and phase references for the whole lifecycle
- [x] Entry skills: `/feature`, `/bug`, `/task`, `/proofs`, `/mr-compose`, `/review-feedback`
- [x] Static audit of the selected ECC skills, agents, hook wiring, MCP configuration and installer
- [x] Retained ECC components vendored, pinned and patched
- [x] Grill with Docs audited and adapted into `/refine` (ticket refinement with decision log)
- [x] Approaches step (from Superpowers' brainstorming) added to planning
- [x] `/refine` strengthened with the opening play-back, why-first question, play-back as you go and a read-only builder check
- [x] Run artifacts moved to a local workspace outside the repository, with history; OpenSpec change made the self-sufficient review artifact; refinement made opt-in
- [x] Only the OpenSpec change is committed: glossary, ADRs, approved sources and TDD evidence moved to the local workspace
- [x] Evidence pack: reviewer-facing artifacts posted to the merge request (comment plus attachments), never to git
- [x] `tasks.md` is the TDD plan (RED/GREEN/REFACTOR per behavior); checkpoint commits removed from `tdd-workflow`
- [x] `tdd-workflow` no longer runs ECC's package manager detector script; the package manager is read from project files
- [x] Read-only agents: `fact-finder`, `acceptance-verifier`, `builder-check` (enforced by their `tools` lists)
- [x] `planner` returns the OpenSpec change content, with `tasks.md` as the TDD plan
- [x] Proposal and design section names aligned with OpenSpec's validator (`## Why`, `## What Changes`, ...)
- [x] Ticket intake, Impact Map method and Sonar result sources defined
- [x] Templates: local workspace files, example OpenSpec change
- [x] Distribution decided: user level (`~/.claude/`); install steps in `user-level/INSTALL.md`
- [x] Rules file with IDs (N-01 to N-17, A-01 to A-08), enforcement listed per rule in `user-level/INSTALL.md`, and a routing table; skills cite IDs, agents carry their rules
- [x] Guard hook for N-01 (workflow artifacts out of repositories), tested on sample inputs; user-level settings with deny and ask rules and workspace access
- [x] Templates installed with the rules (`~/.claude/dev-workflow/templates/`); `/workflow-setup` checks the install and creates a project's workspace
- [x] Lessons stored in `~/.dev-workflow/<project>/lessons.md` and read back at each run and at risk scoring
- [x] Guard hook also runs after shell commands; self-test script (10 cases) installed and run by `/workflow-setup`
- [x] Behavior scenarios for the instructions (`tests/scenarios.md`)
- [x] `tdd-workflow` rewritten for the stack (React + Vitest webapp, Node.js + Mocha BFF); ECC eval addendum removed from `tdd-guide`
- [x] Test pyramid defined and checked (A-08, N-17): BFF functional tests with WireMock required for every endpoint added or modified; level matrix in the plan; acceptance verifier blocks on missing tests
- [x] Instructions condensed for AI readers: about 25,600 to 9,700 words (rules 1,286 to 706; engine 1,395 to 482; agents about 7,100 to 1,950; references about 9,800 to 4,100). `iterative-retrieval` merged into `search-first`; domain-modeling formats merged into its skill

**Remaining**

- [ ] Read GateGuard (`gateguard-fact-force.js`) in full; decide on GateGuard hardening
- [ ] Extract and register GateGuard and, where useful, the commit quality hook
- [ ] Install Sequential Thinking pinned and local; verify its logging stays local
- [ ] Verify the `planner` model pin is allowed in the enterprise environment
- [ ] Verify compatibility with Claude Code Agent Teams
- [ ] Approve and install the `openspec` CLI locally for validation (optional); then validate `user-level/dev-workflow/templates/openspec-change/`
- [ ] Implement the Living Specification page and its composition engine
- [ ] Select mutation testing, performance and screenshot tooling
- [ ] Verify GLab availability and permissions, the upload command, who can open uploaded files, and size limits
- [ ] Investigate GitLab Web notifications; select an automated feedback trigger
- [ ] Try `/refine` on a real ticket
- [ ] Try the light, standard and full presets on real tasks; calibrate the risk thresholds
- [ ] Install on a developer machine following `user-level/INSTALL.md`; run `/workflow-setup check`, the hook self-test and `tests/scenarios.md`; confirm the hook input format and exit-code behavior in the installed Claude Code version
- [ ] Confirm the project's WireMock setup (image from the internal registry, how functional tests start the BFF and WireMock, mapping folder) and align `test-strategy` with it
- [ ] Validate confidentiality controls in the enterprise environment, including the user-level permission rules
- [ ] Verify the SonarQube API calls against the enterprise SonarQube version

## Out of scope for now

Orchestrator Control Center: real-time multiproject board, agent activity visualization, interactive task management, human approval interface, workflow monitoring, centralized merge request tracking. Do not add logging or infrastructure only to anticipate it.

## Current status

Architecture and workflow defined; engine, phases and entry skills written as instructions, **not yet tried on a real task**. Selected ECC components audited statically and vendored. The OpenSpec change is written by hand in OpenSpec's format; the `openspec` CLI is not installed, so nothing has been validated by it. Read-only roles are real agents; a permission rules template exists but is untried. Hooks, Sequential Thinking, the Living Specification page and tooling are not integrated. No enterprise security certification.
