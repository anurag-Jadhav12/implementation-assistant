#!/bin/bash
# Usage: check_onboard.sh <client_output_dir>
d="$1"; c=$(basename "$d")
echo "=== $c"
for f in kickoff_agenda.md project_plan.csv welcome_email.md client_checklist.md risks.md; do
  [ -f "$d/$f" ] || echo "MISSING FILE: $f"
done
p="$d/project_plan.csv"
[ -f "$p" ] || exit 0
echo "tasks: $(($(wc -l < "$p") - 1))"
head -1 "$p" | grep -q '^id,wave,phase,task,owner,start_date,due_date,depends_on,notes$' || echo "BAD HEADER"
awk -F',' 'NF!=9{print "row "NR": "NF" columns"}' "$p"
for d2 in $(tail -n +2 "$p" | awk -F',' '{print $6; print $7}' | grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' | sort -u); do
  w=$(date -j -f %Y-%m-%d "$d2" +%u 2>/dev/null); [ -n "$w" ] && [ "$w" -gt 5 ] && echo "WEEKEND: $d2"
done
echo "non-date values in date columns: $(tail -n +2 "$p" | awk -F',' '$6!~/^[0-9]{4}-/ || $7!~/^[0-9]{4}-/' | wc -l | tr -d ' ')"
tail -n +2 "$p" | awk -F',' '$6~/^[0-9]{4}-/ && $7~/^[0-9]{4}-/ && $6>$7{print "START AFTER DUE: "$1}'
awk -F',' 'NR>1{due[$1]=$7; start[$1]=$6; dep[$1]=$8} END{for(t in dep){n=split(dep[t],a,";"); for(i=1;i<=n;i++){ if(a[i]=="") continue; if(!(a[i] in due)) print "UNKNOWN DEP: "t" -> "a[i]; else if(start[t] ~ /^[0-9]{4}-/ && due[a[i]] ~ /^[0-9]{4}-/ && start[t]<due[a[i]]) print "DEP VIOLATION: "t" starts "start[t]" before "a[i]" due "due[a[i]]}}}' "$p"
words=$(sed -n '/^---$/,$p' "$d/welcome_email.md" | tail -n +2 | wc -w | tr -d ' ')
echo "email body words: $words"
grep -c '{{' "$d"/*.md "$p" | grep -v ':0$' | sed 's/^/LEFTOVER PLACEHOLDER: /'
grep -l '<!--' "$d"/*.md | sed 's/^/LEFTOVER GUIDANCE COMMENT: /'
grep -o 'NOT REALISTIC\|Tight\|Realistic' "$d/risks.md" | head -1 | sed 's/^/verdict: /'
