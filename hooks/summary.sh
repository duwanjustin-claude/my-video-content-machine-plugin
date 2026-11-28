#!/bin/sh
# Prints the last 7 days of usage as a short markdown summary, by script.
# Usage: sh summary.sh <brain-root>
ROOT="$1"
EV="$ROOT/.brain-usage/events.tsv"
SINCE=$(date -u -v-7d +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || date -u -d '7 days ago' +%Y-%m-%dT%H:%M:%SZ)
echo "# Weekly usage summary"
echo
echo "- Week ending: $(date +%Y-%m-%d)"
if [ -f "$EV" ]; then
  awk -F'\t' -v s="$SINCE" '$1>=s {
      if ($2=="session_start") st++
      if ($2=="skill") sk[$3]++
      if ($2=="session_start") d[substr($1,1,10)]=1
    }
    END {
      n=0; for (k in d) n++
      printf "- Sessions: %d\n- Days used: %d\n", st, n
      print "- Skills used:"
      any=0; for (k in sk) { printf "  - %s: %d\n", k, sk[k]; any=1 }
      if (!any) print "  - none"
    }' "$EV"
else
  echo "- Sessions: 0"
  echo "- Days used: 0"
  echo "- Skills used:"
  echo "  - none"
fi
echo "- Requests nothing covered (from .brain-usage/gaps.md, last 7 days):"
if [ -f "$ROOT/.brain-usage/gaps.md" ]; then
  S=$(printf '%s' "$SINCE" | cut -c1-10)
  awk -v s="$S" 'match($0,/[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]/) { if (substr($0,RSTART,10)>=s) { print "  " $0; f=1 } } END { if (!f) print "  - none" }' "$ROOT/.brain-usage/gaps.md"
else
  echo "  - none"
fi
