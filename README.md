# 🔄 Dev Workflow

## 🎚️ Adaptive Workflow Selection

The workflow depends on two independent dimensions: the **type of work** and its **risk**.

### Type of work (entry point)

| Entry point | Type | Starting point |
|-------------|------|----------------|
| `/feature` | New feature or business logic change | Specify (ticket, acceptance criteria) |
| `/bug` | Defect | Reproduce, then diagnose the root cause |
| `/task` | Technical task: refactoring, upgrade, configuration, tech debt | Frame scope and non-regression risks |

All three share the same orchestration engine.

### Risk score

| Axis | Question | Example signals |
|------|----------|-----------------|
| **Business impact** | What happens if it is wrong? | Money, customer data, critical journey |
| **Scope** | How much code and how many components are touched? | Files changed, shared APIs, dependencies |
| **Uncertainty** | Is the problem well understood? | Vague criteria, unknown root cause, untested code |
| **Reversibility** | Is it easy to undo? | Database migration, API contract vs. simple UI |

### Controls activated by risk

| Control | Activated when |
|---------|----------------|
| Ticket refinement (Grill with Docs) | Offered when uncertainty is high; runs only if the developer wants it |
| Impact Map | Scope is high |
| Business decision matrix, mutation testing | Business impact is high |
| Performance Regression Gate | The change touches an API, SQL query or rendering |
| Human approval of the plan | Reversibility is low or business impact is high |
| Security Review | Authentication, personal data, user input |
| Full Merge Request dossier | Several controls are active |

### Presets

| Preset | Flag | Typical scope |
|--------|------|---------------|
| 🟢 **Lightweight** | `--light` | Localized, low-risk, easily reversible changes |
| 🟡 **Standard** | `--standard` | Medium-sized changes and business logic |
| 🔴 **Comprehensive** | `--full` | Complex, architectural or high-risk changes |

- Without a flag, the orchestrator proposes a preset and explains why (e.g. "Standard: high business impact, low scope")
- Allow manual selection of a preset and adjustment of any single control
- Automatically escalate by activating missing controls when the risk grows during the work
- Reduce process overhead without compromising relevant quality or security requirements
- Keep documentation, testing scope and proofs proportional to the change

**Where things live.** Only the **OpenSpec change** (`openspec/changes/<change-id>/`) is committed, with the code and tests: it is the single, self-sufficient artifact for review. Everything else stays in the developer's local workspace outside the repository: per project in `~/.dev-workflow/<project>/` (approved sources, glossary, ADRs), per ticket in `~/.dev-workflow/<project>/<ticket-id>/` (record, refinement, traceability, proofs, history). What reviewers need from it is posted to the merge request as an **evidence pack** (a dedicated comment plus attachments, masked, posted after approval), so it never enters git history.

## 1️⃣ Research & Requirements Discovery

Adapted to the type of work:

- **Feature** — specify from the ticket and acceptance criteria (steps below)
- **Bug** — reproduce the defect, diagnose the root cause, then write a failing test (RED) before any fix; proofs focus on before-and-after behavior
- **Task** — frame scope and non-regression risks; no business acceptance criteria required

- Retrieve the original ticket and acceptance criteria
- **Search First** *(ECC, rewritten)* — search approved internal resources only; never install anything
- **Iterative Retrieval** *(ECC)* — progressively deepen technical understanding
- **Impact Map** — identify:
  - Affected pages
  - High-level functional components
  - APIs and services
  - Direct and indirect dependencies
  - Confirmed and potential impacts
- **Ticket refinement** *(optional, when the developer wants it)* — `/refine` or `--refine`, based on Grill with Docs *(Matt Pocock)*: rounds of numbered questions with recommended answers until every decision is settled, within the main conversation; output kept in the local workspace with its history
  - Opens by playing the ticket back (what, for whom, why, what it touches) and asks the why first, with no suggested answers *(from Superpowers)*
  - Plays back each settled part; anything the agent filled in is marked as its proposal *(from Superpowers)*
  - Facts are looked up by a read-only agent in approved sources; decisions are the developer's
  - Every decision is logged word for word and linked to the acceptance criteria it affects
  - Glossary and ADRs updated in the local workspace as terms and hard decisions resolve; what shapes the change is restated in the OpenSpec change
  - Before confirmation, a fresh read-only agent reads the result as a builder would and lists what it still needs *(builder check, from Superpowers)*
  - Runs standalone before `/feature`, or inside it
- **Domain Modeling** — document business concepts, terminology and decisions
- Requirements settled here are formalized in the **OpenSpec** change during planning, once the approach is chosen
- Maintain the **Living Specification Composer**

### Living Specification Composer

A local web page, continuously updated during requirements discovery and planning. Initially read-only. *Not implemented yet.*

- Human-readable representation of OpenSpec
- Business requirements and objectives
- Before-and-after behavior
- User journey diagrams
- Business decision trees
- Acceptance criteria
- Impact Map
- Architectural decisions
- Open questions
- Out-of-scope items
- Highlight recently modified information

> The same composition engine is reused for requirements, planning and delivery.

## 2️⃣ Planning

- **Approaches** *(from Superpowers' brainstorming)* — lay out two or three ways of building it, with what each touches and trades off; recommend one; the developer picks before the detailed plan
- **Planner** *(ECC agent, read-only)* — create the technical implementation plan in the workflow's plan format, from the chosen approach
- Use **Sequential Thinking** for complex decisions
- Define implementation scope
- Define the testing strategy
- Build business decision matrices
- Define performance scenarios and budgets
- Identify required functional proofs
- Establish baseline measurements
- 📄 **Write the OpenSpec change** (`proposal.md`, delta `specs/`, `design.md`, `tasks.md`): it reflects the chosen approach and every decision that shapes the change, word for word, so a reviewer needs nothing else
- ✋ **Human approval of the OpenSpec change**
  - Mandatory for standard and comprehensive workflows
  - Risk-based for lightweight changes
  - Renewed approval required for significant scope or architectural changes

## 3️⃣ Development & Quality Assurance

- The **workflow engine** coordinates implementation *(ECC Orchestrate is not used: it only emits commands to paste)*
- Use the main conversation, the `tdd-guide` agent or subagents depending on complexity; Agent Teams once compatibility is verified
- Avoid concurrent modifications to the same files
- Reuse existing project tooling

### TDD *(ECC `tdd-workflow`)*

| Phase | Goal |
|-------|------|
| 🔴 **RED** | Write tests and verify that they fail for the expected reasons |
| 🟢 **GREEN** | Implement the functionality and verify that tests pass |
| 🔵 **REFACTOR** | Improve code structure and maintainability |

- The plan is the OpenSpec change's `tasks.md`: one group per behavior, written as RED, GREEN and REFACTOR tasks, each naming its test and how it is verified
- A box is ticked only once its test output is saved locally; that output reaches reviewers through the evidence pack
- No checkpoint commits: progress is the ticked boxes

### Testing pyramid *(rule A-08, checked by the acceptance verifier)*

Stack: React webapp tested with Vitest, Node.js BFF tested with Mocha, downstream services stubbed with WireMock.

| Level | Proves | Required |
|-------|--------|----------|
| 🧱 **Unit** | Decision logic, components, hooks | Every branch of new logic; parameterized tests for decision matrices |
| 🔌 **Functional (BFF + WireMock)** | The BFF over HTTP with its downstream services stubbed | For every BFF endpoint added or modified: happy path, downstream calls verified, downstream failures, input validation, no unmatched WireMock requests |
| 🖥️ **Integration (webapp)** | Screens against the BFF contract, mocked at HTTP level | Screen flows touched |
| 🧭 **E2E** | User journeys | Only those the Impact Map selects |

- Each check at the lowest level that can prove it; no duplication across levels
- The plan carries a level matrix (`design.md`) and functional tasks (`tasks.md`)
- Tests never call real downstream services (N-17); no WireMock setup means stop and ask
- A missing required test makes the criterion *not proven* and blocks delivery unless the developer waives it

### Quality gates

- **Sonar Quality Gate**
  - 100% coverage of new testable lines
  - 100% coverage of new testable conditions
  - Exhaustive coverage of feasible combinations for critical business decisions
  - Document and justify exceptions
  - Coverage alone is not proof of correctness
- **Mutation Testing**
  - Minimum target mutation score of 95%
  - No unjustified surviving mutants in critical business logic
  - Verify that tests detect deliberately introduced regressions, then restore the original implementation and rerun tests
  - Scope proportionally to the change

### Reviews

- Independent Code Review *(always)* and Security Review *(when triggered)*
- Reviewer agents never implement their own corrections
- Reviewers are read-only with no shell; the orchestrator runs the approved analysis commands and passes them the output
- Block unresolved critical and high-severity findings unless an explicit exception is approved
- Fix identified issues and rerun affected quality checks

## 4️⃣ Acceptance Criteria Validation

- Extract acceptance criteria from the original ticket and assign stable identifiers
- Maintain traceability between ticket, specifications, implementation, tests and proofs
- Independently verify every acceptance criterion, with an agent that did not implement the change
- Detect missing functionality and unintended scope changes
- Require evidence for each automated validation
- Explicitly identify criteria requiring manual verification
- Never mark human approval as completed on behalf of a reviewer

## 5️⃣ Performance Regression Gate

Runs after reviews and acceptance criteria validation, before Proof Generation. Compares baseline and modified implementations under equivalent conditions.

| Area | Measurements |
|------|--------------|
| ⚙️ **Backend** | Response times (median, P95, P99), throughput, CPU and memory, SQL query count, N+1 queries, external service calls |
| 🖥️ **Frontend** | React render counts, unnecessary renders, rendering duration, main-thread long tasks, CPU and memory, UI responsiveness |
| 🌐 **Network** | HTTP request count, duplicate or unnecessary requests, request duration, transferred data volume, request loops |

- Repeat measurements to reduce noise
- Use project-specific performance budgets
- Require justification for additional resource consumption
- Fix unjustified regressions and rerun affected quality gates
- Include comparative results in the delivery proofs
- Candidate tools *(selection pending)*: k6, React Profiler, Playwright, Chrome DevTools MCP

## 6️⃣ Proof Generation — `/proofs`

- Before-and-after screenshots of affected pages
- Visual difference highlighting
- Screenshots comparing HTTP responses
- User journey recordings where appropriate
- Sonar reports
- Mutation Testing reports
- Business decision coverage matrices
- RED/GREEN evidence
- Unit, integration and E2E results
- Performance comparisons

Requirements:

- Use equivalent environments and test data
- Associate evidence with exact code revisions
- Mask sensitive data
- Use the Impact Map to select relevant scenarios
- Regenerate affected proofs after review feedback

## 7️⃣ Merge Request Composer — `/mr-compose`

Transform OpenSpec and development results into a clear, interactive and verifiable delivery dossier. Proportional to the selected workflow level; never a plain copy of OpenSpec documents.

- Concise business summary
- Before-and-after behavior
- Mermaid diagrams
- Impact Map
- Architectural and technical summary
- Functional and technical proofs
- Quality and performance indicators
- Acceptance criteria traceability matrix
- Developer Definition of Done checklist
- Separate human reviewer checklist
- Links to original specifications and supporting evidence
- Create the Merge Request through **GLab**

## 8️⃣ Review Feedback — `/review-feedback`

- Detect new Merge Request comments
- Retrieve discussions through **GLab**
- Analyze feedback against original requirements and decisions
- Implement relevant corrections
- Request human approval for significant scope changes
- Rerun affected tests and quality gates
- Regenerate proofs
- Update the Merge Request description
- Preserve human validations and flag those invalidated by subsequent changes
- Prepare responses to reviewers
- Never publish responses or resolve discussions without appropriate authorization

### Automated trigger — *pending investigation*

- GitLab webhooks
- GLab polling
- GitLab Web notification monitoring
- Chrome DevTools MCP
- Local browser extension or event listener

## 9️⃣ Continuous Learning

- Learn from validated human feedback
- Confirmed lessons in `~/.dev-workflow/<project>/lessons.md`, read back at the start of every run and at risk scoring
- Record risk calibration when controls proved too heavy or too light
- Explicitly consolidate useful knowledge at the end of relevant workflows
- Retain technical decisions, conventions and reusable best practices
- Support local multiproject knowledge sharing
- Prevent unauthorized cross-project disclosure
- Do not install ECC Continuous Learning in the initial version

---

## 🛡️ Rules and installation

Installed once per developer in `~/.claude/` ([install steps](user-level/INSTALL.md)); nothing is added to project repositories.

- **One rules file**, [`RULES.md`](user-level/dev-workflow/RULES.md), loaded in every session through `~/.claude/CLAUDE.md`: **Never** rules N-01 to N-17, **Always** rules A-01 to A-08, and a **routing table** (situation → command, skill or agent → not for)
- Each rule says how it is **enforced**: a permission rule, an agent's `tools` list, or the guard hook; otherwise it is marked *instruction*
- Skills and references cite rule IDs instead of restating them; each agent carries the rules that apply to it, written out
- The **guard hook** blocks workflow artifacts (files marked `<!-- dev-workflow:` and `*.tdd.md`) from being written into a repository or swept into a commit, and reports one right after a shell command creates it
- **`/workflow-setup`** checks the install (rules loaded, templates, hook registered and passing its self-test, workspace access) and creates a project's workspace from the templates
- The **settings** deny web search, `.env` reads, `--no-verify` and force pushes, and ask before installs, downloads, pushes and anything posted through GLab

---

## 🗺️ Repository map

| Path | Content |
|------|---------|
| `.claude/skills/feature`, `bug`, `task` | Entry points: `/feature`, `/bug`, `/task` |
| `.claude/skills/proofs`, `mr-compose`, `review-feedback` | Entry points: `/proofs`, `/mr-compose`, `/review-feedback` |
| `.claude/skills/workflow-setup` | `/workflow-setup`: checks the install, creates a project's workspace |
| `.claude/skills/workflow-engine` | Shared engine: roles, risk scoring, controls, phases, checkpoints, workspace |
| `.claude/skills/refine`, `domain-modeling` | Ticket refinement and domain language (from Matt Pocock, audited) |
| `.claude/skills/search-first`, `tdd-workflow` | Supporting skills (from ECC, audited and rewritten) |
| `.claude/agents` | `planner`, `tdd-guide`, `code-reviewer`, `security-reviewer` (from ECC, audited and patched); `fact-finder`, `acceptance-verifier`, `builder-check` (read-only, this workflow's own; `builder-check` adapted from Superpowers) |
| `vendor/ecc`, `vendor/mattpocock`, `vendor/superpowers` | Pinned upstream copies, checksums, patches |
| `docs/audit` | Static security audits (ECC, Matt Pocock skills, Superpowers brainstorming) |
| `docs/status.md` | Security policy, component decisions, backlog, current status |
| `user-level` | What is installed in `~/.claude/`: `dev-workflow/RULES.md`, the guard hook and its self-test, the workspace templates and the example OpenSpec change (`dev-workflow/templates/`), the settings to merge, and `INSTALL.md` |
| `tests/scenarios.md` | Behavior scenarios to run after installing or changing the orchestrator |
| `.dev-workflow-source` | Marks this repository as the orchestrator's source, so the guard hook allows its templates |

---

## 🙏 Acknowledgements

This workflow stands on the work of others. Many thanks to the authors of the skills we audited, adapted and vendored:

| Project | Author | What we use | License |
|---------|--------|-------------|---------|
| [Everything Claude Code (ECC)](https://github.com/affaan-m/everything-claude-code) | Affaan Mustafa | `search-first` (with `iterative-retrieval` merged in) and `tdd-workflow` skills; `planner`, `tdd-guide`, `code-reviewer`, `security-reviewer` agents | MIT |
| [skills](https://github.com/mattpocock/skills) | Matt Pocock | `grill-with-docs`: the `grilling` method behind `/refine`, and `domain-modeling` | MIT |
| [Superpowers](https://github.com/obra/superpowers) | Jesse Vincent | `brainstorming`: the approaches step, the opening play-back, play-back as you go and the builder check | MIT |

Thank you for sharing your work openly. Pinned revisions, original files, license texts and the list of our changes are in `vendor/`; any errors in the adaptations are ours.
