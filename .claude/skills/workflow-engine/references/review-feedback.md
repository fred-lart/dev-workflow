# Review feedback (`/review-feedback`)

Manual trigger (automation pending; candidates: GitLab webhook, GLab polling, GitLab Web notifications, Chrome DevTools MCP, browser extension; choose none before the notification mechanism is confirmed).

1. Fetch discussions with GLab; keep human reviewers only.
2. Classify each against requirements, OpenSpec change and decisions: correction, improvement, scope/architecture change (needs approval), question, disagreement with a recorded decision.
3. Present the analysis with a proposed action per comment; wait.
4. Implement approved corrections with the same TDD cycle (N-11, N-12). Scope/architecture changes only after approval.
5. Rerun affected tests, gates, acceptance, performance.
6. Update the OpenSpec change if requirements, design or tasks changed.
7. Regenerate affected proofs; prepare a new [evidence pack](evidence-pack.md).
8. Update the MR description.
9. Draft replies: what changed, which commit, which proof; or why not applied, citing the requirement or decision. Never post, resolve or approve without authorization (N-04, N-09).

Keep every human validation; flag one as *possibly invalidated* (with reason) when a change touches what it covered; never remove or re-check it.

Output per comment: class, action, status; then reruns, regenerated proofs, invalidated validations, draft replies.
