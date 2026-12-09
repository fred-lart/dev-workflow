# Vendored Matt Pocock skills

Source: [github.com/mattpocock/skills](https://github.com/mattpocock/skills) by Matt Pocock. Thank you for sharing it.
Pinned commit: `1fffdf0c54d934d4cde43044cdf7477ec5284dfd` (2026-12-09, "grilling: done means every fact looked up"), package version `1.3.2`, license MIT (see `LICENSE`).
Audit: [docs/audit/mattpocock-skills-audit.md](../../docs/audit/mattpocock-skills-audit.md)

`upstream/` holds unmodified copies of `grill-with-docs` and the two skills it delegates to, `grilling` and `domain-modeling`. Verify with: `cd vendor/mattpocock/upstream && sha256sum -c ../checksums.txt`

The deployed versions are `.claude/skills/refine/` and `.claude/skills/domain-modeling/`. Differences are listed in [PATCHES.md](PATCHES.md), with diffs in `patches/`.

## Upgrading

Review the upstream diff statically, update `upstream/`, `checksums.txt`, `PATCHES.md` and the deployed files, then this file.
