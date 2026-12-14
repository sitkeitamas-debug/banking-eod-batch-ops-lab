-- 1. Failed or critical batch job runs on a given business date
SELECT
    run_id,
    job_name,
    status,
    error_code,
    affected_records,
    started_at,
    ended_at
FROM batch_job_runs
WHERE business_date = '2026-12-14'
  AND status IN ('FAILED', 'CRITICAL')
ORDER BY started_at DESC;

-- 2. Batch jobs exceeding their expected duration threshold (in seconds)
SELECT
    job_name,
    duration_sec,
    threshold_sec,
    status,
    started_at
FROM batch_job_runs
WHERE business_date = '2026-12-14'
  AND duration_sec > threshold_sec
ORDER BY duration_sec DESC;

-- 3. Stuck jobs still marked as RUNNING past the EOD window
SELECT
    run_id,
    job_name,
    started_at,
    status
FROM batch_job_runs
WHERE status = 'RUNNING'
  AND started_at < NOW() - INTERVAL '1 hour';
