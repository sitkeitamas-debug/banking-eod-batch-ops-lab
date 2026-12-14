#!/bin/bash

LOG_FILE="$1"

if [ -z "$LOG_FILE" ] || [ ! -f "$LOG_FILE" ]; then
  echo "Usage: $0 <path_to_batch_log>"
  exit 1
fi

TOTAL_JOBS=$(wc -l < "$LOG_FILE")
WARN_COUNT=$(grep -c "\[WARN\]" "$LOG_FILE")
ERROR_COUNT=$(grep -c "\[ERROR\]" "$LOG_FILE")
CRIT_COUNT=$(grep -c "\[CRITICAL\]" "$LOG_FILE")

echo "=========================================="
echo " BANKING EOD BATCH OPS - RUN SUMMARY"
echo "=========================================="
echo "Target Log : $LOG_FILE"
echo "Total Entries : $TOTAL_JOBS"
echo "WARN (Slow)   : $WARN_COUNT"
echo "ERROR (Fail)  : $ERROR_COUNT"
echo "CRITICAL      : $CRIT_COUNT"
echo "------------------------------------------"

if [ "$CRIT_COUNT" -gt 0 ]; then
  echo "BATCH STATUS: [CRITICAL] - EOD chain impacted, immediate escalation required!"
elif [ "$ERROR_COUNT" -gt 0 ]; then
  echo "BATCH STATUS: [WARNING] - Failed job(s) detected, verify retry status and rerun rules."
elif [ "$WARN_COUNT" -gt 0 ]; then
  echo "BATCH STATUS: [WARNING] - Slow batch execution detected, monitor SLA window."
else
  echo "BATCH STATUS: [OK] - All scheduled EOD jobs completed within SLA."
fi

echo "------------------------------------------"
echo "Non-OK Batch Events (WARN / ERROR / CRITICAL):"
grep -E "\[(WARN|ERROR|CRITICAL)\]" "$LOG_FILE"
echo "=========================================="
