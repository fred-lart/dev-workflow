# Controls

*Proposal, to be calibrated on real tasks.* A control is active when its condition is true. Presets are shortcuts that force a set of controls.

| Control | Activated when |
|---------|----------------|
| Grill with Docs, OpenSpec specification | Uncertainty >= 2 (feature) |
| Root-cause diagnosis | Always for `bug` |
| Impact Map | Scope >= 2 |
| Living Specification page | OpenSpec specification is active |
| Business decision matrix, parameterized tests | Business impact >= 2 |
| Mutation testing | Business impact >= 2, scoped to the change |
| Sonar quality gate (new lines and conditions) | Always |
| Performance regression gate | The change touches an API, SQL query or rendering |
| Security review | Authentication, personal data or user input |
| Human approval of the plan | Reversibility >= 2 or business impact >= 2 |
| Renewed approval | Significant scope or architectural change |
| Full merge request dossier | Three or more controls above are active |

## Presets

| Preset | Forces |
|--------|--------|
| `--light` | Always-on controls only, plus root-cause diagnosis for bugs |
| `--standard` | Plan approval, impact map, decision matrix where relevant |
| `--full` | Every control, including security review and performance gate |

## Dependencies on pending work

- ECC components (Planner, TDD Workflow, reviewers, Orchestrate) are used only once audited and pinned.
- Mutation testing and performance tooling selection is pending.
