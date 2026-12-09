#!/usr/bin/env bash
# dev-workflow guard. Enforces rule N-01: workflow artifacts never enter a repository.
#   workflow-guard.sh        PreToolUse on Bash, Write, Edit, MultiEdit: blocks the call.
#   workflow-guard.sh post   PostToolUse on Bash: reports artifacts a shell command just created.
# A workflow artifact is a file containing the marker "<!-- dev-workflow:" (rule A-07)
# or a TDD evidence report (*.tdd.md).
# Exit 0 lets the tool call run; exit 2 blocks it and shows the message to Claude.
# Reads the hook input from stdin. Needs only bash, grep, sed and git.

set -u
mode="${1:-pre}"
input=$(cat)
project="${CLAUDE_PROJECT_DIR:-$PWD}"
marker='<!-- dev-workflow:'

# The orchestrator's own source repository holds templates with the marker; it opts out with this file.
[ -f "$project/.dev-workflow-source" ] && exit 0

block() {
  printf 'Blocked by dev-workflow rule N-01: %s\nWorkflow artifacts belong in ~/.dev-workflow/<project>/<ticket-id>/, never in the repository. Only the OpenSpec change, the code and the tests are committed. Move the file to the workspace; do not try another way to write or commit it.\n' "$1" >&2
  exit 2
}

# Workflow artifacts present in the repository's working tree (staged, modified or untracked).
scan_tree() {
  cd "$project" 2>/dev/null || return 0
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || return 0
  local f
  while IFS= read -r -d '' f; do
    [ -f "$f" ] || continue
    case "$f" in *.tdd.md) found="$found $f"; continue ;; esac
    head -c 4096 "$f" 2>/dev/null | grep -qF "$marker" && found="$found $f"
  done < <({ git diff --cached --name-only -z; git diff --name-only -z; git ls-files --others --exclude-standard -z; } 2>/dev/null)
  return 0
}
found=""

tool=$(printf '%s' "$input" | grep -oE '"tool_name"[[:space:]]*:[[:space:]]*"[A-Za-z]+"' | head -n1 | sed -E 's/.*"([A-Za-z]+)"$/\1/')

case "$tool" in
  Write|Edit|MultiEdit)
    path=$(printf '%s' "$input" | grep -oE '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n1 | sed -E 's/.*"([^"]*)"$/\1/')
    case "$path" in
      "$project"/*) ;;      # inside the repository: check it
      *) exit 0 ;;          # workspace or elsewhere: allowed
    esac
    case "$path" in *.tdd.md) block "TDD evidence report inside the repository ($path)" ;; esac
    case "$input" in *"$marker"*) block "workflow artifact written inside the repository ($path)" ;; esac
    [ -f "$path" ] && head -c 4096 "$path" 2>/dev/null | grep -qF "$marker" \
      && block "editing a workflow artifact inside the repository ($path)"
    exit 0
    ;;
  Bash)
    if [ "$mode" = post ]; then
      scan_tree
      [ -n "$found" ] && block "workflow artifacts are now in the repository's working tree:$found. The command has already run: move them to the workspace now, before anything else"
      exit 0
    fi
    printf '%s' "$input" | grep -qE 'git([[:space:]]+-[cC][[:space:]]+[^[:space:]]+)*[[:space:]]+(add|commit|stash)' || exit 0
    scan_tree
    [ -n "$found" ] && block "workflow artifacts in the working tree, which this command could commit:$found"
    exit 0
    ;;
esac
exit 0
