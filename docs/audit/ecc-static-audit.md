# ECC static security audit

Static review of **Everything Claude Code (ECC)** for the components selected in the orchestrator handoff. No ECC code was executed: the repository was cloned (shallow, git hooks disabled, LFS skipped) into a directory outside this project and read with `grep` and file reads only.

## Audited revision

| Item | Value |
|------|-------|
| Repository | `github.com/affaan-m/everything-claude-code` (package metadata points to `affaan-m/ECC`) |
| Commit | `4adeee6732a12d1540f49a4d50a38ce8c97f9a53` (2026-11-19, merge of PR #4052) |
| Version file | `2.2.3` |
| License | MIT |

The commit is the tip of the default branch, not a tagged release. Pin this commit, or a tag you choose after review.

## Scope and limits

**Covered.** The skills `search-first`, `iterative-retrieval`, `tdd-workflow`, `plan-orchestrate`, `gateguard`; the agents `planner`, `code-reviewer`, `security-reviewer`, `tdd-guide`; the hook wiring (`hooks/hooks.json` and its metadata); the hook scripts around GateGuard, commit quality and Bash logging; the MCP configuration; the installer and the dependency manifests.

**Method per item.** *Read* means the file was read. *Pattern-checked* means it was searched for network, process, filesystem and environment use, and the hits were read in context.

**Not covered.** The other ~320 skills, ~70 agents and ~100 commands, the `ecc2` and `docker` directories, the `orch-*` commands, the worktree orchestration scripts, and the tests. `gateguard-fact-force.js` (2,848 lines) and `tdd-workflow` were pattern-checked, not read in full. No dynamic behavior was observed. Absence of a finding is not proof of absence.

**Not a certification.** This is the input for the enterprise security review, not a replacement for it.

> **Implementation status.** The recommended extraction has been applied for the skills and agents: see `vendor/ecc/` and [docs/status.md](../status.md). Hooks and Sequential Thinking are not extracted yet.

## Summary of decisions

| Component | Handoff decision | Audit result | New decision |
|-----------|------------------|--------------|--------------|
| `iterative-retrieval` | Provisionally retain | No tools, no network, pattern only | **Retain as is** |
| `planner` agent | Retain | Read-only tools (`Read, Grep, Glob`), prompt-defense baseline | **Retain**, adapt plan format |
| `tdd-guide` agent, `tdd-workflow` skill | Retain, strengthen | No network use found; defaults to 80% coverage | **Retain**, raise thresholds to our gates |
| `search-first` skill | Retain without public search | Built around public search and package installation | **Fork and rewrite** |
| `code-reviewer` agent | Retain, restricted | Has `Bash`, which breaks the read-only rule | **Retain after removing `Bash`** |
| `security-reviewer` agent | Retain, internal registry | Has `Bash`; instructs `npm audit` | **Retain with restricted commands** |
| Orchestrate | Pending audit | Not an agent coordination engine (see below) | **Do not rely on it**; our workflow engine orchestrates |
| GateGuard | Retain conditionally | No network in script or libraries; state outside the project | **Retain with hardening** |
| Commit quality hook | Retain conditionally | Local tools only, no network | **Retain with configuration** |
| Bash command logging | Disable | Script exists but is not registered by default | **Keep unregistered** |
| Sequential Thinking MCP | Retain conditionally | Config uses unpinned `npx -y` | **Replace the launch method** |
| Continuous Learning | Defer | An observation hook is registered by default | **Exclude explicitly** |
| ECC Tools GitHub App | Exclude | Not examined | Exclude |

## Findings

Severity: **High** blocks extraction as is. **Medium** needs a change before use. **Low** is a note.

### High

**H1. The default hook wiring includes components the policy excludes.**
`hooks/hooks.json` registers by default, among others, `pre:observe:continuous-learning` (async, matcher `.*`, runs `skills/continuous-learning-v2/hooks/observe.sh`, 977 lines, which writes `observations.jsonl` per project), `stop:cost-tracker`, and `stop:desktop-notify`. Observation of every tool call conflicts with "defer Continuous Learning" and "no systematic Bash logging". Installing ECC as a plugin loads the whole graph. *Verified: hook IDs and descriptions from `hooks.metadata.json`, wiring from `hooks.json`; the content of `observe.sh` was pattern-checked only.*
**Action.** Do not install ECC as a plugin. Vendor only the selected files and register only the hooks we choose.

**H2. `search-first` conflicts with the confidentiality policy.**
It searches npm, PyPI, GitHub and the web, tells the agent to use external MCP servers such as Context7, delegates to a general-purpose agent with open tools, and its examples run `npm install <package>`. *Verified by reading the full skill.*
**Action.** Rewrite it: keep need analysis, evaluation matrix and adopt/extend/build decision; replace the sources with approved internal resources; remove installation steps and require human approval for any new dependency.

**H3. The Sequential Thinking MCP entry downloads code at launch.**
`mcp-configs/mcp-servers.json` launches it with `npx -y @modelcontextprotocol/server-sequential-thinking`: unpinned, fetched from the public registry on each start. The same file contains ~35 other servers, many remote or auto-downloaded (`@latest`, HTTP endpoints). *Verified.*
**Action.** Use only the Sequential Thinking entry, from the internal registry, pinned to an exact version, started over local STDIO. Do not import the other entries.

### Medium

**M1. The orchestrator the handoff assumed does not exist in ECC.**
`/orchestrate` exists only as a legacy shim (`legacy-command-shims/commands/orchestrate.md`) and translated docs. The maintained `plan-orchestrate` skill is *generative only*: it reads a plan and emits slash commands for the user to paste, and never runs them. The `orch-*` commands (`orch-add-feature`, `orch-fix-defect`, ...) and the worktree scripts (`scripts/orchestrate-worktrees.js`, `scripts/lib/tmux-worktree-orchestrator.js`) were not audited. *Verified for `plan-orchestrate`; the others by listing only.*
**Action.** Our `workflow-engine` stays the orchestrator. Audit the `orch-*` commands only if we want to reuse them.

**M2. The reviewer agents have `Bash`.**
`code-reviewer` and `security-reviewer` declare `tools: Read, Grep, Glob, Bash`. The handoff requires read-only reviewers with approved analysis commands. `security-reviewer` also tells the agent to run `npm audit --audit-level=high`, which must go through the internal registry. *Verified from frontmatter and text.*
**Action.** Remove `Bash` from `code-reviewer` and supply the diff in the prompt, or allow only `git diff` and `git log` through permission rules. For `security-reviewer`, allow only the approved audit command with the internal registry configured.

**M3. GateGuard keeps state outside the project and can be switched off by environment.**
State is written to `~/.gateguard` (or `GATEGUARD_STATE_DIR`), shared by all projects of the user. `GATEGUARD_DISABLED=1` and `ECC_GATEGUARD` disable it, and `GATEGUARD_METRICS` enables metrics. The script and its `gateguard-*` libraries contain no HTTP, socket or `child_process` use. The skill text mentions an optional `pip install gateguard-ai`. *Verified by pattern search over the script and libraries; behavior not read in full.*
**Action.** Set `GATEGUARD_STATE_DIR` per project, keep metrics off, set the disable variables in a managed settings file the agent cannot change, never install `gateguard-ai`, and read the full script before approval.

**M4. The dependency chain points at the public registry.**
`package-lock.json` has 304 entries, all resolved from `registry.npmjs.org`. Runtime dependencies are five, exact versions (`@iarna/toml`, `ajv`, `js-yaml`, `sql.js`, `zod`); no install-time lifecycle scripts besides `prepack`. `install.sh` runs `npm install --ignore-scripts`. *Verified.*
**Action.** If we vendor files, we need none of this. If we run the installer, mirror these packages into the internal registry first and rewrite the lockfile.

**M5. The commit quality hook overlaps existing checks.**
`pre-bash-commit-quality.js` runs before `git commit`: it spawns `git`, the project's local `node_modules/.bin/eslint`, and `pylint` from `PATH`, with `shell: false`; no network. It is a Claude Code hook, not a Git hook, so it does not replace the project's hooks and may duplicate them. *Verified spawn targets.*
**Action.** Enable it only where the project has no equivalent check, or disable its lint step.

**M6. Third-party and networked hooks.**
`mcp-health-check.js` uses `http`, `https` and `spawn`, and is wired to every `mcp__` tool call; `insaits-security-wrapper.js` expects `pip install insa-its`. *Verified by pattern search.*
**Action.** Exclude both.

### Low

- **L1.** `post-bash-command-log.js` is the Bash command logger. It writes under the Claude config directory and redacts JWTs. It is *not* referenced from `hooks/hooks.json`. Keep it unregistered.
- **L2.** The Plan Canvas UI in ECC loads Mermaid from `cdn.jsdelivr.net` by default. Do not reuse that pattern for our Living Specification page; vendor the library locally.
- **L3.** `scripts/lib/compute-sponsor.js` and `scripts/lib/nasiko-release.js` reference external endpoints. They are not part of the selected components.
- **L4.** The agents begin with a "Prompt Defense Baseline" (role lock, secrets, untrusted input). Keep it; it is consistent with our policy.
- **L5.** `planner` pins `model: opus` in frontmatter. Check that model is available and allowed in the enterprise environment.

## Component notes

| Component | Evidence |
|-----------|----------|
| `iterative-retrieval` | Read in full. Pseudo-code only; a 3-cycle limit; references an external social post, which is not fetched. |
| `planner` | Read in full. Read-only tools. Its plan template differs from ours (no acceptance IDs, no risk score); adapt. |
| `tdd-guide` | Frontmatter and head read. Tools `Read, Write, Edit, Bash, Grep`; it is an implementation agent, not a reviewer. Targets 80% coverage; our gate is 100% of new lines and conditions. |
| `tdd-workflow` | Pattern-checked. Uses placeholders for test commands; says to require human review for network installers and chained shell commands. |
| `plan-orchestrate` | Read in full. Generative router; fails closed on steps that cannot carry scope; treats plan text as untrusted input. |
| GateGuard | Wiring and metadata read; script pattern-checked. |
| Commit quality | Spawn and file-access sites read. |

## Pinning record

SHA-256 of the files at commit `4adeee6732a12d1540f49a4d50a38ce8c97f9a53`:

| File | SHA-256 |
|------|---------|
| `skills/iterative-retrieval/SKILL.md` | `b453b16d3e36174b8487c05ab807d0321a66c2d058812b2ae129d82824183725` |
| `skills/search-first/SKILL.md` | `76835db48dd910061d2e4271b1151793d2fddbabeb2d2866eed068b3580c55d5` |
| `skills/tdd-workflow/SKILL.md` | `32cadd702f7430e87a626c1e9f4044b11b288ed41588c625f0c3e2a73fea15ce` |
| `skills/plan-orchestrate/SKILL.md` | `df127a46f7b5db2608f00da04d0cdfe5ed4a075ecc7e2876189e1de26c99d4fe` |
| `skills/gateguard/SKILL.md` | `de155882076fb4c04e83d76140d30b8efb3f25240d8b3363f03a5074c0748bd2` |
| `agents/planner.md` | `63aba865206bac9cb5887542fb01b97656e7701faff98e091aa77057ba9860bc` |
| `agents/code-reviewer.md` | `9dd23be23d65f18126e10f7680fc1eb2576ec54a427d076ff2f870bd0bafd5d2` |
| `agents/security-reviewer.md` | `813e4062bed5f42ab25dd02a0070f682058ffe9508198fcfdbb2c31296f93b7b` |
| `agents/tdd-guide.md` | `979afbb40c42bfdd02fc308c130d7e257f5d6dd5f6531ef2562644862f6b7771` |
| `scripts/hooks/gateguard-fact-force.js` | `8c2cae4c15401943045193610e2c25df1a378ac5913234977446fecac6d99229` |
| `scripts/hooks/pre-bash-commit-quality.js` | `f1c460c4309e90f46ed71e90e80252f965260fbe1e29a17bb3e23eacba731437` |
| `scripts/hooks/pre-bash-dispatcher.js` | `5ddf5ec18c25272b5874f5fa5a19243ceb6fdf978b3c81fa04e337c59ed25716` |
| `scripts/hooks/post-bash-command-log.js` | `b3bd3a2214b91e75dde5d391c9c8ee32c47e9a20fc40ccdf05b5efd3f15581e8` |
| `hooks/hooks.json` | `07a8498fb68431608e332d4e4efcb7b262925aa83f374c775e2772591e108575` |

## Recommended extraction approach

1. Vendor the selected files into this repository under a `vendor/ecc/` folder with the commit hash and checksums above; do not install the plugin or run the ECC installer.
2. Apply our changes as small, documented patches on top of the vendored copies (rewrite `search-first`, drop `Bash` from `code-reviewer`, restrict `security-reviewer`, adapt `planner`).
3. Register hooks explicitly in our own settings: GateGuard and, where useful, the commit quality hook; nothing else.
4. Re-run this audit's checks on every upgrade of the pinned commit.

## Open items

- Read `gateguard-fact-force.js` and `tdd-workflow` in full; read `observe.sh` if Continuous Learning is ever reconsidered.
- Audit the `orch-*` commands and worktree scripts if reuse is wanted.
- Verify that Sequential Thinking runs locally and that its logs stay local: this depends on the MCP server's own source, which is outside ECC and was not examined.
- Check GateGuard's behavior across several projects with a shared home directory.
- Confirm Agent Teams compatibility, which this audit did not test.
