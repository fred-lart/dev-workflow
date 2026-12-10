# Risk scoring

*To calibrate on real tasks.* Check the Risk calibration table in `lessons.md` first; adjust if a similar ticket was misjudged. Score 0–3 per axis, one-line reason each.

| Axis | 0 | 1 | 2 | 3 |
|------|---|---|---|---|
| Business impact | Cosmetic | Minor feature | Core flow | Money, personal data, critical journey |
| Scope | One file | One component | Several components or a shared API | Cross-cutting, several services |
| Uncertainty | Understood | Minor unknowns | Vague criteria, unknown root cause | Poorly understood, untested code |
| Reversibility | Trivial | Easy rollback | Coordinated rollback | Migration, public contract |

Preset: **light** if no axis >1 and total ≤3; **full** if any axis =3 or total ≥8; else **standard**.

Re-score after each phase and immediately when: the root cause is in shared code; the Impact Map finds an unexpected dependency; a migration or public contract appears; untested legacy code is in the path. Higher score adds controls; lower never removes them alone.
