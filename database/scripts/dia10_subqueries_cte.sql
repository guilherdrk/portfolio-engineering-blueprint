-- 1
SELECT
	s.name AS skill_name,
	s.category AS skill_category,
	s.years_experience AS skill_years_experience
FROM skills s 
WHERE s.years_experience > ((SELECT AVG(years_experience) FROM skills))
ORDER BY skill_years_experience DESC, skill_name ASC;

-- 2
SELECT 
	p.id AS project_id,
	p.slug AS project_slug,
	p.title AS project_title
FROM projects p 
WHERE EXISTS(SELECT 1 FROM project_adrs pa WHERE pa.project_id = p.id)
ORDER BY p.id ASC;


-- 3
SELECT 
	s.id AS skill_id,
	s.name AS skill_name,
	s.category AS skill_category
FROM skills s 
WHERE NOT EXISTS (SELECT 1 FROM project_skills ps WHERE ps.skill_id = s.id);

-- 4 
WITH project_metrics AS (
	SELECT
		p.id AS project_id,
		p.slug AS project_slug,
		SUM(CASE WHEN e.event_type = 'PROJECT_VIEW' THEN 1 ELSE 0 END) AS total_views,
		SUM(CASE WHEN e.event_type = 'ADR_OPEN' THEN 1 ELSE 0 END) AS total_adr_opens,
		COUNT(e.id) AS total_events
	FROM projects p 
	LEFT JOIN analytics_events e ON e.project_id = p.id 
	GROUP BY p.id, p.slug
)
SELECT
    project_id,
    project_slug,
    total_views,
    total_adr_opens,
    total_events,
	COALESCE(
    	ROUND(100.0 * total_adr_opens / NULLIF(total_views, 0), 1),
        0.0
    ) AS adr_open_rate_pct
FROM project_metrics
ORDER BY total_events DESC, project_id ASC;


-- 5
WITH project_views AS (
    SELECT
        p.id AS project_id,
        p.slug AS project_slug,
        COUNT(e.id) AS total_views
    FROM projects p
    LEFT JOIN analytics_events e
        ON e.project_id = p.id
        AND e.event_type = 'PROJECT_VIEW'
    GROUP BY p.id, p.slug
),
avg_views AS (
    SELECT AVG(total_views) AS avg_total_views
    FROM project_views      
)
SELECT
    pv.project_id,
    pv.project_slug,
    pv.total_views,
    ROUND(av.avg_total_views, 2) AS avg_views
FROM project_views pv
CROSS JOIN avg_views av
WHERE pv.total_views > av.avg_total_views
ORDER BY pv.total_views DESC;   

