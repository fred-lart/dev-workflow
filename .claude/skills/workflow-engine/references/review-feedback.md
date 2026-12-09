# Phase: Review feedback (`/review-feedback`)

*Handles feedback from human reviewers on a GitLab merge request, through GLab. GLab availability and permissions are to be verified in the target environment.*

## Procedure

1. **Detect** new comments on the merge request (manual trigger for now, see Trigger).
2. **Retrieve** the discussions through GLab. Keep only comments from actual human reviewers. Ignore bot and pipeline messages.
3. **Analyze** each comment against the original requirements, the plan and the recorded decisions. Classify it:
   - *Correction*: a defect or deviation from the requirements
   - *Improvement*: optional, within scope
   - *Scope or architecture change*: needs human approval
   - *Question*: needs an answer, not a code change
   - *Disagreement*: the comment conflicts with a recorded decision
4. **Present the analysis** to the developer with a proposed action per comment, before changing anything.
5. **Implement** the approved corrections, following the same TDD cycle and rules (N-11, N-12) as the main workflow.
6. **Request approval** for significant scope or architectural changes. Do not implement them before it is given.
7. **Rerun** the affected tests, quality gates, acceptance validation and performance gate. Scope the rerun to the change.
8. **Update the OpenSpec change** when a correction changes requirements, design or tasks, so it stays the self-sufficient reference.
9. **Regenerate** the affected proofs, tied to the new revision, and prepare a new [evidence pack](evidence-pack.md) (posted after approval; the earlier one is marked superseded).
10. **Update** the merge request description.
11. **Prepare responses** to reviewers as drafts.

## Human validations

- Preserve every existing human validation (approvals, checked reviewer items).
- When a new change touches what a validation covered, flag that validation as **possibly invalidated** and say why. Do not remove it and do not re-check it.

## Responses

- Drafts only. Do **not** post replies, resolve discussions or approve on a reviewer's behalf without explicit authorization from the developer.
- A reply states what changed, in which commit, and links to the updated proof.
- When a comment is not applied, the draft explains why, with reference to the requirement or decision.

## Trigger

Manual for the initial version. The automated trigger is **pending investigation**. Candidates:

| Mechanism | Notes |
|-----------|-------|
| GitLab webhook | Needs an endpoint reachable from GitLab, to be checked against the enterprise network |
| GLab polling | Simple, local, with a delay |
| GitLab Web notification monitoring | Not confirmed: determine whether the page uses polling, WebSockets or another mechanism before choosing |
| Chrome DevTools MCP | Could observe the page, to be assessed |
| Local browser extension or event listener | To be assessed |

Do not select an architecture before the notification mechanism is confirmed.

## Output

Per comment: classification, action taken or proposed, status. Then the list of rerun checks, regenerated proofs, invalidated validations and draft replies.
