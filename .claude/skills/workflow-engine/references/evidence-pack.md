# Evidence pack: posting local artifacts to the merge request

The workspace files stay out of git. What reviewers need from them is **posted to the merge request** instead: GitLab stores comments and uploaded files outside the repository, so they never appear in git history.

*Mechanism to verify in the enterprise environment: GLab availability, the upload command for the installed GLab version (GitLab endpoint `POST /projects/:id/uploads`), who can open uploaded files on the project, and size limits.*

## What is posted

| Artifact (local workspace) | Posted as | When |
|----------------------------|-----------|------|
| Traceability matrix (`traceability.md`) | Inline section | Always |
| TDD evidence (`proofs/tdd/*.tdd.md`): RED and GREEN output, filed by task number so each ticked box in `tasks.md` has its output | Inline section | Always |
| Refinement (`refinement.md`): decision log, refined criteria, parked questions | Inline section | If a refinement was run |
| Glossary terms and ADRs touched by this change | Inline section, excerpts only | If any |
| Screenshots, visual diffs, HTTP response comparisons, recordings | Uploaded attachments, linked from the evidence comment | If produced |
| Sonar, mutation and performance reports | Inline summary; full report uploaded | If produced |
| Run record (`record.md`): preset, controls, approvals, exceptions | Inline summary | Always |

Never posted: facts with file paths outside the repository, local workspace paths, history versions, anything not masked.

## Format

One dedicated comment on the merge request, **"Evidence pack"**, separate from the description:

```markdown
## Evidence pack · revision <short-sha>

<details><summary>Traceability (AC-01 … AC-05)</summary>

…matrix…
</details>

<details><summary>TDD evidence (RED → GREEN)</summary>

…
</details>

<details><summary>Refinement: decision log (D-01 … D-12)</summary>

…
</details>

### Attachments
- Before / after: Cart page → ![…](/uploads/…)
```

Every section names the code revision it belongs to. The merge request description links to this comment.

## Procedure

1. **Select** the artifacts from the table above for the active controls.
2. **Mask** sensitive data in every file and image (personal data, tokens, internal hostnames, customer identifiers); check the result.
3. **Show the developer** the list of what will be posted and the masked content. Post nothing until they approve (N-04).
4. **Upload** the binary files, then **post** the evidence comment with GLab.
5. **Record** in `record.md` what was posted, when, and for which revision.

## After review feedback

Uploaded files and posted comments cannot be quietly replaced. For a new revision:

- post a new evidence pack for the new revision, with only the regenerated parts plus a line saying which earlier sections still hold;
- edit the earlier evidence comment's title to add **(superseded by revision <sha>)**; never delete it;
- update the description's link to the current pack.
