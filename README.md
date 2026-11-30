# Dev Workflow

## 1. Research and Requirements Discovery

* Retrieve the ticket and its acceptance criteria.
* Search First (ECC): search exclusively within approved internal resources.
* Iterative Retrieval (ECC): progressively deepen technical understanding.
* Impact Map: identify affected pages, high-level functional components, APIs and dependencies.
* Grill with Docs (Matt Pocock): clarify requirements and challenge assumptions with the developer.
* Domain Modeling: document business concepts, terminology and decisions.
* Living Specification Composer: continuously update a human-readable visual specification through a local web page.
* Formalize specifications using OpenSpec.

## 2. Planning

* Planner (ECC): create the technical implementation plan.
* Use Sequential Thinking for complex decisions.
* Define the testing strategy.
* Build business decision matrices.
* Define performance scenarios and budgets.
* Establish baseline performance measurements.
* Require mandatory human approval before implementation.

## 3. Development and Quality Assurance

* Orchestrate (ECC): coordinate implementation.
* Use subagents or Agent Teams depending on complexity.
* ECC TDD:
    * RED: write tests and verify that they fail for the expected reasons.
    * GREEN: implement the functionality and verify that tests pass.
    * REFACTOR: improve code structure and maintainability.
* Sonar Quality Gate:
    * 100% coverage of new testable lines.
    * 100% coverage of new testable conditions.
    * Exhaustive coverage of feasible combinations for critical business decisions.
* Mutation Testing:
    * Minimum target mutation score of 95%.
    * No unjustified surviving mutants in critical business logic.
* Integration testing.
* End-to-end testing.
* Independent Code Review.
* Security Review.
* Fix identified issues and rerun affected quality checks.

## 4. Functional and Performance Validation

* Acceptance Criteria Validation:
    * Independently verify every acceptance criterion from the original ticket.
    * Establish traceability between requirements, implementation, tests and proofs.
    * Identify missing functionality and unintended scope changes.
* Performance Regression Gate:
    * Compare baseline and modified API performance.
    * Measure response times, throughput, CPU and memory consumption.
    * Detect additional SQL queries and N+1 issues.
    * Detect unnecessary React renders.
    * Measure frontend rendering performance.
    * Detect redundant HTTP requests.
    * Fix unjustified performance regressions.

## 5. Proof Generation

* Before-and-after screenshots of affected pages.
* Visual difference highlighting.
* Screenshots comparing HTTP responses.
* User journey recordings where relevant.
* Sonar coverage reports.
* Mutation Testing reports.
* Business decision coverage matrices.
* RED/GREEN test evidence.
* Unit, integration and E2E test results.
* Before-and-after performance comparisons.
* Associate proofs with the exact code revision.
* Remove or mask sensitive information.

## 6. Merge Request Composer

* Transform OpenSpec specifications into a visual, human-readable delivery document.
* Provide a concise business summary.
* Present before-and-after behavior.
* Generate Mermaid diagrams.
* Include the Impact Map of affected pages and components.
* Summarize architectural and technical decisions.
* Include functional and technical proofs.
* Include quality and performance indicators.
* Include an acceptance criteria traceability matrix.
* Include a developer Definition of Done checklist.
* Include a separate human reviewer checklist.
* Link to original specifications and supporting evidence.
* Create the Merge Request through GLab.

## 7. Review Feedback

* Detect new GitLab Merge Request comments.
* Retrieve discussions through GLab.
* Analyze feedback from actual human reviewers.
* Implement relevant corrections.
* Request human approval for significant scope or architectural changes.
* Rerun affected quality, functional and performance checks.
* Regenerate affected proofs.
* Update the Merge Request description.
* Preserve human validations and flag any invalidated approvals.
* Prepare responses to reviewers.

## 8. Continuous Learning

* Learn from validated human feedback.
* Use Claude Code's native memory capabilities.
* Retain technical decisions, conventions and reusable best practices.
* Support local, multiproject knowledge sharing.
* Do not install ECC Continuous Learning for the initial version.

---

## Security and Confidentiality Policy

* Selectively install ECC components rather than the entire plugin.
* No automatic public searches.
* Restrict searches to approved internal resources.
* Require human approval before introducing external dependencies.
* Use the company's internal npm registry.
* Allow npm audit only through the approved internal infrastructure.
* Use approved local executables.
* Prevent unauthorized automatic package downloads.
* Use Sequential Thinking through local STDIO.
* Retain Sequential Thinking logs locally.
* Retain GateGuard subject to security hardening.
* Retain commit quality hooks.
* Preserve compatibility with existing Git hooks.
* Avoid redundant quality checks.
* Disable systematic Bash command logging.
* Support centralized local multiproject storage.
* Do not install the ECC Tools GitHub App.
* Do not install unapproved external MCP servers.
* Pin and audit component versions.
* Apply least-privilege permissions to agents.
* Keep reviewers independent from implementation agents.
* Prevent unauthorized external data transfers.
* Perform static security audits without executing repository code.

## Remaining Tasks

* [ ] Complete the static security audit of ECC orchestration.
* [ ] Complete the audit of selected hooks and dependencies.
* [ ] Verify compatibility with Claude Code Agent Teams.
* [ ] Define custom orchestration skills.
* [ ] Implement the Living Specification Composer.
* [ ] Implement the Impact Map.
* [ ] Implement Acceptance Criteria Validation.
* [ ] Implement the Performance Regression Gate.
* [ ] Implement Proof Generation.
* [ ] Implement the Merge Request Composer.
* [ ] Implement Review Feedback.
* [ ] Investigate GitLab Web notification mechanisms.
* [ ] Select an automated feedback trigger mechanism.
* [ ] Test and approve the complete workflow within the enterprise environment.

## Future Evolution — Currently Out of Scope

* Orchestrator Control Center.
* Real-time multiproject board.
* Agent activity visualization.
* Interactive task management.
* Centralized human approval interface.
* Real-time workflow monitoring.

---

**Current status:** Functional architecture defined, security audit partially completed, implementation and enterprise security approval pending. Quality thresholds and technical integrations remain subject to validation.
