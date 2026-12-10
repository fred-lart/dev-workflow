# Evidence pack

Workspace content reviewers need, posted to the MR (outside git history). To verify: GLab version and upload command (`POST /projects/:id/uploads`), who can open uploads, size limits.

| Content | Form | When |
|---------|------|------|
| Traceability matrix | Inline | Always |
| TDD evidence by task number | Inline | Always |
| Run summary (preset, controls, approvals, exceptions) | Inline | Always |
| Refinement decision log, refined criteria, parked questions | Inline | Refinement run |
| Glossary terms / ADRs touched | Inline excerpts | If any |
| Sonar, mutation, performance | Inline summary + uploaded report | If produced |
| Screenshots, diffs, recordings | Uploads linked from the comment | If produced |

Never posted: local paths, history versions, unmasked content.

One comment, `## Evidence pack · revision <sha>`, one `<details>` section per item, then attachment links. The MR description links to it.

1. Select items for the active controls.
2. Mask (N-05); re-check.
3. Show the list and masked content; post nothing before approval (N-04).
4. Upload files, post the comment with GLab.
5. Record in `record.md`: what, when, revision.

New revision: post a new pack (changed parts + which earlier sections still hold); retitle the old one `(superseded by revision <sha>)`, never delete it; relink from the description.
