-- 1
SHOW INDEX FROM analytics_events;

-- 2
EXPLAIN
SELECT
    id,
    project_id,
    duration_ms,
    created_at
FROM analytics_events
WHERE event_type = 'PROJECT_VIEW'
  AND referrer = 'linkedin'
  AND created_at >= NOW() - INTERVAL 7 DAY;

-- 3
CREATE INDEX idx_analytics_type_ref_date
    ON analytics_events (event_type, referrer, created_at);

-- 4a
EXPLAIN
SELECT
    id,
    project_id,
    duration_ms,
    created_at
FROM analytics_events
WHERE event_type = 'PROJECT_VIEW'
  AND referrer = 'linkedin'
  AND created_at >= NOW() - INTERVAL 7 DAY;

-- 4b
EXPLAIN ANALYZE
SELECT
    id,
    project_id,
    duration_ms,
    created_at
FROM analytics_events
WHERE event_type = 'PROJECT_VIEW'
  AND referrer = 'linkedin'
  AND created_at >= NOW() - INTERVAL 7 DAY;


-- 5
EXPLAIN
SELECT
    id,
    project_id,
    duration_ms,
    created_at
FROM analytics_events
WHERE referrer = 'linkedin'
  AND created_at >= NOW() - INTERVAL 7 DAY;