-- 1

SELECT
    p.id,
    p.slug,
    COUNT(ps.project_id) AS total_highlights
FROM projects p
LEFT JOIN project_skills ps
    ON ps.project_id = p.id
   AND ps.is_highlight = TRUE
GROUP BY
    p.id,
    p.slug
ORDER BY
    total_highlights DESC,
    p.id ASC;

-- 2

SELECT
    cm.id,
    cm.sender_name,
    cm.inquiry_type,
    cm.status
FROM contact_messages cm
LEFT JOIN message_status_history msh
    ON msh.message_id = cm.id
WHERE msh.id IS NULL
ORDER BY cm.id ASC;

-- 3

WITH ranked_events AS (
    SELECT
        referrer,
        event_type,
        duration_ms,
        created_at,
        ROW_NUMBER() OVER (
            PARTITION BY referrer
            ORDER BY duration_ms DESC, created_at DESC, id DESC
        ) AS rn
    FROM analytics_events
    WHERE duration_ms IS NOT NULL
      AND referrer IN ('linkedin', 'github', 'direct')
)
SELECT
    referrer,
    event_type,
    duration_ms,
    created_at
FROM ranked_events
WHERE rn = 1
ORDER BY duration_ms DESC;