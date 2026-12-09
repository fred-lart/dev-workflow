# Vendored ECC components

Source: [github.com/affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code) by Affaan Mustafa. Thank you for sharing it.
Pinned commit: `4adeee6732a12d1540f49a4d50a38ce8c97f9a53` (2026-11-19), version `2.2.3`, license MIT (see `LICENSE`).
Audit: [docs/audit/ecc-static-audit.md](../../docs/audit/ecc-static-audit.md)

`upstream/` holds unmodified copies. The deployed versions live in `.claude/skills/` and `.claude/agents/`. Every difference is recorded in [PATCHES.md](PATCHES.md) and in `patches/`.

## Upstream checksums (SHA-256)

| File | SHA-256 |
|------|---------|
| `skills/iterative-retrieval/SKILL.md` | `b453b16d3e36174b8487c05ab807d0321a66c2d058812b2ae129d82824183725` |
| `skills/search-first/SKILL.md` | `76835db48dd910061d2e4271b1151793d2fddbabeb2d2866eed068b3580c55d5` |
| `skills/tdd-workflow/SKILL.md` | `32cadd702f7430e87a626c1e9f4044b11b288ed41588c625f0c3e2a73fea15ce` |
| `agents/planner.md` | `63aba865206bac9cb5887542fb01b97656e7701faff98e091aa77057ba9860bc` |
| `agents/code-reviewer.md` | `9dd23be23d65f18126e10f7680fc1eb2576ec54a427d076ff2f870bd0bafd5d2` |
| `agents/security-reviewer.md` | `813e4062bed5f42ab25dd02a0070f682058ffe9508198fcfdbb2c31296f93b7b` |
| `agents/tdd-guide.md` | `979afbb40c42bfdd02fc308c130d7e257f5d6dd5f6531ef2562644862f6b7771` |

Verify with: `cd vendor/ecc/upstream && sha256sum -c ../checksums.txt`

## Not vendored

Hooks (GateGuard, commit quality), the installer, MCP configurations and every other ECC component. See the audit for the conditions under which hooks may be added.

## Upgrading

1. Review the upstream diff between the pinned commit and the new one, statically.
2. Repeat the audit checks on changed files.
3. Update `upstream/`, the checksums, `PATCHES.md` and the patches, then this file.
