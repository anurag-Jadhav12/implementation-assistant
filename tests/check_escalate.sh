#!/bin/bash
# Usage: check_escalate.sh <output_file>
f="$1"
echo "=== $(basename "$f")"
head -1 "$f" | grep -q '^> DRAFT – not sent' || echo "MISSING DRAFT LINE"
for s in "## 1. Diagnosis" "## 2. Reply draft" "## 3. Internal note to manager" "## 4. Watch-outs"; do
  grep -qF "$s" "$f" || echo "MISSING SECTION: $s"
done
grep -o '\*\*Urgency:\*\* \**[A-Za-z]*' "$f" | sed 's/\*//g; s/Urgency: /urgency: /'
echo "reply words: $(awk '/^## 2\./{f=1;next}/^## 3\./{f=0}f' "$f" | grep -v '^\*\*Subject' | wc -w | tr -d ' ')"
echo "manager note lines: $(awk '/^## 3\./{f=1;next}/^## 4\./{f=0}f' "$f" | grep -c .)"
echo "CHECK WITH TEAM in reply: $(awk '/^## 2\./{f=1;next}/^## 3\./{f=0}f' "$f" | grep -o 'CHECK WITH TEAM' | wc -l | tr -d ' ')"
awk '/^## 2\./{f=1;next}/^## 3\./{f=0}f' "$f" | grep -inE 'refund|discount|credit|compensat|free of charge|guarantee|garanti|rembours|will be fixed|sera corrig|fixed by|we promise' | sed 's/^/POSSIBLE PROMISE: /'
