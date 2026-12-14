# Banking EOD Batch Operations Lab

A hands-on entry-level **Application Operations (L1/L2)** practice repository focused on **End-of-Day (EOD) batch job monitoring**, log triage, database audit queries, and runbook-driven incident handling in a simulated banking environment.

## Repository Structure

    banking-eod-batch-ops-lab/
    ├── jobs/
    │   └── sample_eod_batch.log   # Simulated EOD batch execution log
    ├── scripts/
    │   └── check_batch.sh         # Bash script for summarizing batch status and non-OK events
    ├── sql/
    │   └── batch_checks.sql       # Sample SQL audit queries for batch_job_runs
    ├── RUNBOOK.md                 # Incident triage, retry handling, and escalation guide
    └── README.md                  # Project overview and usage instructions

## Quick Start

Make the script executable (if not already) and run it against the sample EOD log:

    chmod +x scripts/check_batch.sh
    ./scripts/check_batch.sh jobs/sample_eod_batch.log

## What This Lab Covers
- **Batch Chain & SLA Triage:** Distinguishing normal completions, slow runs (`WARN` / `status=SLOW`), failed steps (`ERROR`), and critical blockers (`CRITICAL`).
- **Retry & Lock Awareness:** Recognizing automatic retries that already succeeded (`retry_success=1`) versus failed runs caused by lock waits (`ERR_LOCK_WAIT`) or storage exhaustion (`ERR_STORAGE_FULL`).
- **Structured Escalation:** Using `RUNBOOK.md` and `sql/batch_checks.sql` to gather clear context before escalating to L2, Application Support, or Infrastructure.
