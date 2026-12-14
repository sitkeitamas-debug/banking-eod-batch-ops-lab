# Banking EOD Batch Operations - Runbook

## 1. Quick Triage
Run the batch summary script against the target EOD log:

    ./scripts/check_batch.sh jobs/sample_eod_batch.log

Check:
- Are there any `[CRITICAL]` events impacting downstream EOD jobs or morning customer availability?
- Did a `[FAILED]` job already recover via an automatic retry (`retry_success=1`)?
- Are there slow jobs (`[WARN]` / `duration > threshold`) that could push the EOD window past cut-off times?

## 2. Common Scenarios & Actions

### Scenario A: Slow Batch Execution (`[WARN]` / `status=SLOW`)
- **Meaning:** The job finished (or is running), but took longer than its expected threshold (e.g., `EOD_SEPA_CLEARING`).
- **Action:** Check if subsequent dependent jobs are delayed. Do not kill or restart a running job unless instructed by L2/Application Support. Note the duration and threshold in the shift handover/ticket.

### Scenario B: Transient Failure with Successful Retry (`[ERROR]` followed by `[INFO]` retry success)
- **Meaning:** A job failed once (e.g., `ERR_BATCH_TIMEOUT`), and automated retry succeeded (`retry_success=1`).
- **Action:** Verify record counts and confirm no duplicate or missing items remain. **Do not manually re-run** a job that already completed cleanly on retry.

### Scenario C: Database Lock / Contention (`ERR_LOCK_WAIT`)
- **Meaning:** The job hit a lock wait on database rows/tables (e.g., `EOD_DIRECT_DEBIT`).
- **Action:** Check the failed job and affected record count via `sql/batch_checks.sql`. Coordinate with L2/DBA/Application Support before re-running to avoid compounding lock contention.

### Scenario D: Infrastructure / Storage Failure (`[CRITICAL]` / `ERR_STORAGE_FULL`)
- **Meaning:** A critical batch step failed due to disk/storage exhaustion on a batch node (e.g., `EOD_ACCOUNT_STATEMENTS` on `batch-node-01`).
- **Action:** Immediately open a high-priority incident and escalate to L2 / Infrastructure / On-Call. Do not force-rerun impacted jobs until storage space is freed and verified.

## 3. Escalation Checklist
When escalating to L2 / Application Support / Infrastructure, include:
- Business date and exact timestamps (`YYYY-MM-DD HH:MM:SS`)
- Job name(s) (`JOB=...`) and node name (`node=...`)
- Severity (`WARN`, `ERROR`, `CRITICAL`) and error code (`code=...`)
- Whether retry already occurred or manual action was taken
