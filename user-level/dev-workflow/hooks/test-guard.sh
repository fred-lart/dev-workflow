#!/usr/bin/env bash
# Self-test for workflow-guard.sh. Creates a throwaway Git repository in a temporary
# folder, feeds the hook sample inputs, and checks it allows or blocks each one.
# Touches nothing else. Usage: bash ~/.claude/dev-workflow/hooks/test-guard.sh
set -u
hook="$(cd "$(dirname "$0")" && pwd)/workflow-guard.sh"
tmp=$(mktemp -d) || exit 1
trap 'rm -rf "$tmp"' EXIT
repo="$tmp/repo"; ws="$tmp/workspace"
mkdir -p "$repo" "$ws" && cd "$repo" && git init -q && echo 'export const a = 1' > app.js
pass=0; fail=0
check() { # name, expected exit code, mode, json
  local got
  printf '%s' "$4" | CLAUDE_PROJECT_DIR="$repo" bash "$hook" "$3" >/dev/null 2>&1; got=$?
  if [ "$got" = "$2" ]; then pass=$((pass+1)); echo "ok    $1"; else fail=$((fail+1)); echo "FAIL  $1 (expected $2, got $got)"; fi
}
m='<!-- dev-workflow:record -->'
check "commit with a clean tree is allowed" 0 pre '{"tool_name":"Bash","tool_input":{"command":"git add -A && git commit -m x"}}'
check "write a code file is allowed" 0 pre "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$repo/src/a.ts\",\"content\":\"x\"}}"
check "write a marked file in the workspace is allowed" 0 pre "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$ws/record.md\",\"content\":\"$m\"}}"
check "write a marked file in the repository is blocked" 2 pre "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$repo/docs/record.md\",\"content\":\"$m\"}}"
check "edit a .tdd.md file in the repository is blocked" 2 pre "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$repo/proofs/a.tdd.md\",\"old_string\":\"a\",\"new_string\":\"b\"}}"
printf '%s\n# Run record\n' "$m" > "$repo/record.md"
check "a shell command that left a marked file is reported" 2 post '{"tool_name":"Bash","tool_input":{"command":"cat > record.md"}}'
check "commit with a marked file in the tree is blocked" 2 pre '{"tool_name":"Bash","tool_input":{"command":"git commit -am x"}}'
check "an unrelated command is allowed before running" 0 pre '{"tool_name":"Bash","tool_input":{"command":"ls"}}'
rm "$repo/record.md"; mkdir -p "$repo/sub"; echo x > "$repo/sub/my notes.tdd.md"
check "git add with a .tdd.md file (space in name) is blocked" 2 pre '{"tool_name": "Bash", "tool_input": {"command": "git add ."}}'
rm -r "$repo/sub"
check "a clean tree after a command is allowed" 0 post '{"tool_name":"Bash","tool_input":{"command":"ls"}}'
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
