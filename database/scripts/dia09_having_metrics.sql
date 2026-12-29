-- 1
SELECT 
	p.id AS project_id,
	p.slug AS project_slug,
	COUNT(e.id) AS total_views
FROM projects p 
INNER JOIN analytics_events e ON e.project_id = p.id
WHERE e.event_type = 'PROJECT_VIEW'
GROUP BY p.id, p.slug
HAVING COUNT(e.id) >= 3
ORDER BY total_views DESC;

-- 2
SELECT 
	a.referrer AS analytics_events_referrer,
	COUNT(*) AS total_events,
	ROUND(AVG(duration_ms), 1) AS avg_duration_ms
FROM analytics_events a
WHERE a.duration_ms IS NOT NULL
GROUP BY a.referrer
HAVING AVG(a.duration_ms) > 3500
ORDER BY avg_duration_ms DESC;

-- 3
SELECT
	s.name AS skill_name,
	s.category AS skill_category,
	COUNT(ps.project_id) AS total_projects
FROM skills s 
INNER JOIN project_skills ps ON ps.skill_id = s.id 
GROUP BY s.id, s.name, s.category 
HAVING COUNT(ps.project_id) >= 3
ORDER BY total_projects DESC, skill_name  ASC;

-- 4
SELECT
	p.id AS project_id,
	p.slug AS project_slug,
	SUM(CASE WHEN e.event_type = 'PROJECT_VIEW' THEN 1 ELSE 0 END) AS total_views,
	SUM(CASE WHEN e.event_type = 'ADR_OPEN' THEN 1 ELSE 0 END) AS total_adr_opens,
	COUNT(e.id) AS total_events
FROM projects p 
LEFT JOIN analytics_events e ON e.project_id = p.id 
GROUP BY p.id, p.slug
ORDER BY total_events DESC, project_id ASC;

-- 5

SELECT
	p.id AS project_id,
	p.slug AS project_slug,
	SUM(CASE WHEN e.event_type = 'PROJECT_VIEW' THEN 1 ELSE 0 END) AS total_views,
	SUM(CASE WHEN e.event_type = 'ADR_OPEN' THEN 1 ELSE 0 END) AS total_adr_opens,
	COUNT(e.id) AS total_events,
	COALESCE(
    ROUND(100.0 * SUM(CASE WHEN e.event_type = 'ADR_OPEN' THEN 1 ELSE 0 END)
    / NULLIF(SUM(CASE WHEN e.event_type = 'PROJECT_VIEW' THEN 1 ELSE 0 END) , 0), 1),
    0.0
	) AS adr_open_rate_pct
FROM projects p 
LEFT JOIN analytics_events e ON e.project_id = p.id 
GROUP BY p.id, p.slug
ORDER BY total_events DESC, project_id ASC;