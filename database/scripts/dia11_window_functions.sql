-- 1
SELECT
    name,
    category,
    years_experience,
    ROW_NUMBER() OVER (ORDER BY years_experience DESC, name ASC) AS row_num,
    RANK() OVER (ORDER BY years_experience DESC) AS rnk,
    DENSE_RANK() OVER (ORDER BY years_experience DESC) AS dense_rnk
FROM skills
ORDER BY years_experience DESC, name ASC;

-- 2
SELECT
    category,
    name,
    years_experience,
    ROW_NUMBER() OVER (
        PARTITION BY category
        ORDER BY years_experience DESC, name ASC
    ) AS rank_in_category
FROM skills
ORDER BY category ASC, rank_in_category ASC;

-- 3 
WITH ranked_skills AS (
    SELECT
        category,
        name,
        years_experience,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY years_experience DESC, name ASC
        ) AS rank_in_category
    FROM skills
)
SELECT
    category,
    name,
    years_experience
FROM ranked_skills
WHERE rank_in_category = 1
ORDER BY category ASC;

-- 4

WITH latest_events AS (
    SELECT
        p.slug AS project_slug,
        e.event_type,
        e.referrer,
        e.duration_ms,
        ROW_NUMBER() OVER (
            PARTITION BY e.project_id
            ORDER BY e.created_at DESC, e.id DESC
        ) AS rn
    FROM analytics_events e
    INNER JOIN projects p
        ON e.project_id = p.id
)
SELECT
    project_slug,
    event_type,
    referrer,
    duration_ms
FROM latest_events
WHERE rn = 1;