#!/usr/bin/env bash
# Update the Status of a weekly issue in the "26-Week Roadmap" project.
# Usage: scripts/week-status.sh <issue-number> <Todo|In Progress|Done>
set -euo pipefail

NUM="${1:?Issue number required}"
STATE="${2:?Todo|In Progress|Done required}"

OWNER=22Teikk
PROJECT=3
PID=PVT_kwHOBlGj584BwfSE
FIELD=PVTSSF_lAHOBlGj584BwfSE

case "$STATE" in
  Todo) OPT=f75ad846 ;;
  "In Progress") OPT=47fc9ee4 ;;
  Done) OPT=98236657 ;;
  *) echo "Invalid state: $STATE" >&2; exit 2 ;;
esac

ITEM=$(gh project item-list "$PROJECT" --owner "$OWNER" --limit 200 --format json \
  | jq -r --argjson n "$NUM" '.items[] | select(.content.number == $n) | .id')

[ -n "$ITEM" ] || { echo "Issue #$NUM is not in the project" >&2; exit 1; }

gh project item-edit --id "$ITEM" --project-id "$PID" \
  --field-id "$FIELD" --single-select-option-id "$OPT" >/dev/null

echo "Issue #$NUM -> $STATE"