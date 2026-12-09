<!-- dev-workflow:approved-sources -->
# Approved sources: <project>

Created by `/workflow-setup` in `~/.dev-workflow/<project>/approved-sources.md` (never in the repository) and filled in by the developer. `search-first`, the `fact-finder` agent and ticket intake use only what is listed here (rule N-02). Anything not listed is not approved.

| Source | Location or tool | Notes |
|--------|------------------|-------|
| Repository code and docs | This repository | Always approved |
| Internal package registry | *URL of the internal registry* | Proposals only; installation needs human approval |
| Internal documentation | *Wiki, ADR folder, design docs* | |
| Other internal repositories | *GitLab group, access method* | |
| Ticket system | *How tickets are read, for example `glab issue view` or an approved internal MCP server* | Read only |
| SonarQube | *Internal server URL and access method* | Read only |
| Internal skills and agents | `.claude/skills`, `.claude/agents` | |

Public sources (web search, public code search, public registries, external MCP servers) are not approved unless listed above with the approval reference.
