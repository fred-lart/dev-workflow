# Superpowers `brainstorming`: static audit

Static review; nothing executed. Shallow clone with git hooks disabled, outside this project.

| Item | Value |
|------|-------|
| Repository | `github.com/obra/superpowers` |
| Commit | `22f0b463e7a5e579904dd6211a520321035526f7` (2026-11-03, release v7.0.2) |
| License | MIT |

## Read

- `skills/brainstorming/SKILL.md` and `builder-check-prompt.md`: in full.
- `skills/brainstorming/scripts/` (visual companion server and helpers): pattern-checked only.
- `hooks/hooks.json`: read.

## Findings

- **Instructions are safe to adapt.** `SKILL.md` declares no tools and runs nothing.
- **Self-triggering (medium).** The description says it "MUST" be used before any creative work, so it would trigger on its own and compete with this workflow. *Not installed; only the approaches method is adapted.*
- **Web research (medium).** Its recon step includes "the web". *Removed: approved internal sources only.*
- **Open-tool subagent (medium).** The builder check dispatches a general-purpose subagent. *Adopted in `/refine` with a read-only agent limited to the repository.*
- **Visual companion (medium).** `server.cjs` serves a local page and WebSocket, binding `127.0.0.1` by default; the start script suggests `0.0.0.0` in containers; the page references a logo on an external domain, which the browser would fetch. It uses `child_process` in at least one place. *Not deployed. Read in full and remove external references before reusing it for the Living Specification page.*
- **Session hook (medium).** Installed as a plugin, Superpowers registers a `SessionStart` hook that runs on every session start, clear and compaction. *Plugin not installed.*
- **Own pipeline (low).** Writes design docs to `docs/superpowers/specs/` and hands off to `writing-plans`. *Replaced by our run folder and planning.*

## Decision

Adapt the approaches method into planning, and the opening play-back, play-back as you go and builder check into `/refine`. Do not install the plugin or the skill. See `vendor/superpowers/`.
