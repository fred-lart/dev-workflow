# Vendored Superpowers material

Source: [github.com/obra/superpowers](https://github.com/obra/superpowers) by Jesse Vincent. Thank you for sharing it.
Pinned commit: `22f0b463e7a5e579904dd6211a520321035526f7` (2026-11-03, release v7.0.2), license MIT (see `LICENSE`).
Audit: [docs/audit/superpowers-brainstorming-audit.md](../../docs/audit/superpowers-brainstorming-audit.md)

`upstream/` holds unmodified copies of `skills/brainstorming/SKILL.md` and `builder-check-prompt.md`, kept for provenance. Verify with: `cd vendor/superpowers/upstream && sha256sum -c ../checksums.txt`

Nothing from Superpowers is installed as a skill or plugin. Its "Lay out the approaches" method is adapted into `.claude/skills/workflow-engine/references/approaches.md`; see [PATCHES.md](PATCHES.md).
