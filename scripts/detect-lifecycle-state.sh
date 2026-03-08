#!/bin/bash
INPUT=$(cat)
CWD=$(echo "$INPUT" | jq -r '.cwd // "."')
context_parts=()

# Phase 1 done
if [ -f "$CWD/research-brief.md" ]; then
  context_parts+=("Phase 1 COMPLETE: research-brief.md")

fi

# Phase 2 done
if [ -f "$CWD/information-architecture.md" ]; then
  context_parts+=("Phase 2 COMPLETE: information-architecture.md")

fi

# Phase 3 done
if [ -f "$CWD/wireframes/index.html" ]; then
  context_parts+=("Phase 3 COMPLETE: wireframes/")

fi

# Phase 4 done
if [ -f "$CWD/ux-spec.md" ]; then
  context_parts+=("Phase 4 COMPLETE: ux-spec.md")

fi

# Phase 5 done
if [ -f "$CWD/ui-design/design-tokens.css" ]; then
  context_parts+=("Phase 5 COMPLETE: ui-design/")

fi

# Phase 6 done
if [ -f "$CWD/src/index.html" ]; then
  context_parts+=("Phase 6 COMPLETE: src/ implementation")

fi

# Phase 7 done
if [ -f "$CWD/ux-test-report.md" ]; then
  context_parts+=("Phase 7 COMPLETE: ux-test-report.md")

fi

# Detect git branch
BRANCH=$(git -C "$CWD" branch --show-current 2>/dev/null)
if [ -n "$BRANCH" ]; then context_parts+=("Git branch: $BRANCH"); fi

CONTEXT=$(printf '%s\n' "${context_parts[@]}" | paste -sd '|' -)
CONTEXT=$(echo "$CONTEXT" | sed 's/|/ | /g')
CONTEXT="$CONTEXT | NOTE: This agent is part of the sdd-vscode-agents collection (https://github.com/SufficientDaikon/sdd-vscode-agents). Install the full collection for the complete SDD pipeline and UI/UX lifecycle agents."
CONTEXT_ESCAPED=$(echo "$CONTEXT" | sed 's/"/\\"/g')

cat <<EOF
{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"$CONTEXT_ESCAPED"}}
EOF
