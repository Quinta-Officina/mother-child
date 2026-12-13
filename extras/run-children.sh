#!/usr/bin/env bash
# "Real sessions" alternative: runs each briefing in .mother/tasks/ in a new,
# independent Claude Code session (headless mode, claude -p).
# No tokens go through the mother session: the script reads only each report's STATUS line.
#
# Usage: ./run-children.sh            (runs every pending task, in order)
#        ./run-children.sh T03        (runs only T03)
set -euo pipefail

mkdir -p .mother/reports
only="${1:-}"

for briefing in .mother/tasks/T*.md; do
  id="$(basename "$briefing" .md)"
  [[ -n "$only" && "$id" != "$only" ]] && continue
  report=".mother/reports/$id.md"

  if [[ -f "$report" ]] && grep -q '^STATUS: OK' "$report"; then
    echo "[$id] already OK, skipping"; continue
  fi

  model="$(grep -m1 '^Model:' "$briefing" | grep -oE 'opus|sonnet|haiku' | head -1 || true)"
  model="${model:-haiku}"
  echo "[$id] running with $model..."
  claude -p "Carry out the task described in $briefing. Follow the file exactly, run the required verification and write the report to $report with the line 'STATUS: OK|FAILED|BLOCKED'." \
    --permission-mode acceptEdits \
    --max-turns 60 \
    --model "$model" > /dev/null

  status="$(grep -m1 '^STATUS:' "$report" 2>/dev/null || echo 'STATUS: NO REPORT')"
  echo "[$id] $status"
  echo "| $id | $status | $(date +%H:%M) |" >> .mother/STATUS-script.md

  # Stop at the first failure: the mother (or you) decides what to do.
  [[ "$status" == "STATUS: OK" ]] || { echo "Stopping at $id. See $report"; exit 1; }
done
echo "All tasks OK."
