# Approved sources

Copy this file to `~/.dev-workflow/<project>/approved-sources.md` on the developer's machine (not into the project repository) and fill it in. The `search-first` skill searches only what is listed here. Anything not listed is not approved.

| Source | Location or tool | Notes |
|--------|------------------|-------|
| Repository code and docs | This repository | Always approved |
| Internal package registry | *URL of the internal registry* | Proposals only; installation needs human approval |
| Internal documentation | *Wiki, ADR folder, design docs* | |
| Other internal repositories | *GitLab group, access method* | |
| Internal skills and agents | `.claude/skills`, `.claude/agents` | |

Public sources (web search, public code search, public registries, external MCP servers) are not approved unless listed above with the approval reference.
