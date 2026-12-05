# 🔄 Dev Workflow

## 🎚️ Adaptive Workflow Selection

| Level | Entry point | Typical scope |
|-------|-------------|---------------|
| 🟢 **Lightweight** | `/feature --light` | Localized bug fixes, small UI changes, low-risk modifications |
| 🟡 **Standard** | `/feature --standard` | Medium-sized features and business logic changes |
| 🔴 **Comprehensive** | `/feature --full` | Complex features, architectural changes, high-risk modifications |

`/feature` alone selects the level automatically.

- Automatically assess complexity, scope, dependencies and risks
- Allow manual workflow selection
- Automatically escalate when unexpected complexity is discovered
- Reduce process overhead without compromising relevant quality or security requirements
- Keep documentation, testing scope and proofs proportional to the change

## 1️⃣ Research & Requirements Discovery

- Retrieve the original ticket and acceptance criteria
- **Search First** *(ECC)* — restricted to approved internal resources
- **Iterative Retrieval** *(ECC)* — progressively deepen technical understanding
- **Impact Map** — identify:
  - Affected pages
  - High-level functional components
  - APIs and services
  - Direct and indirect dependencies
  - Confirmed and potential impacts
- **Grill with Docs** *(Matt Pocock)* — clarify requirements and challenge assumptions with the developer, within the main conversation
- **Domain Modeling** — document business concepts, terminology and decisions
- Formalize requirements using **OpenSpec** (authoritative source of requirements)
- Maintain the **Living Specification Composer**

### Living Specification Composer

A local web page, continuously updated during requirements discovery and planning. Initially read-only.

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

- **Planner** *(ECC)* — create the technical implementation plan
- Use **Sequential Thinking** for complex decisions
- Define implementation scope
- Define the testing strategy
- Build business decision matrices
- Define performance scenarios and budgets
- Identify required functional proofs
- Establish baseline measurements
- ✋ **Human approval**
  - Mandatory for standard and comprehensive workflows
  - Risk-based for lightweight changes
  - Renewed approval required for significant scope or architectural changes

## 3️⃣ Development & Quality Assurance

- **Orchestrate** *(ECC)* — coordinate implementation
- Use subagents or Claude Code Agent Teams depending on complexity
- Avoid concurrent modifications to the same files
- Reuse existing project tooling

### ECC TDD

| Phase | Goal |
|-------|------|
| 🔴 **RED** | Write tests and verify that they fail for the expected reasons |
| 🟢 **GREEN** | Implement the functionality and verify that tests pass |
| 🔵 **REFACTOR** | Improve code structure and maintainability |

Preserve evidence of test execution.

### Testing pyramid

- Exhaustive unit testing of decision logic
- Integration testing of component interactions
- E2E testing of relevant user journeys
- Avoid unnecessary duplication between test levels
- Use parameterized tests for business decision matrices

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

- Independent Code Review and Security Review
- Reviewer agents never implement their own corrections
- Reviewers restricted to read-only capabilities and approved analysis commands
- Block unresolved critical and high-severity findings unless an explicit exception is approved
- Fix identified issues and rerun affected quality checks

## 4️⃣ Acceptance Criteria Validation

- Extract acceptance criteria from the original ticket and assign stable identifiers
- Maintain traceability between ticket, specifications, implementation, tests and proofs
- Independently verify every acceptance criterion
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
- Use Claude Code's native memory capabilities
- Explicitly consolidate useful knowledge at the end of relevant workflows
- Retain technical decisions, conventions and reusable best practices
- Support local multiproject knowledge sharing
- Prevent unauthorized cross-project disclosure
- Do not install ECC Continuous Learning in the initial version
