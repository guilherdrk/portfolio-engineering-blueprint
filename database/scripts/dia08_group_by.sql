-- 1
SELECT 
	COUNT(*) AS total_events,
	COUNT(project_id) AS events_with_projects,
	COUNT(DISTINCT project_id) AS distinct_projects
FROM analytics_events ae;


-- 2
SELECT
	event_type AS analytics_event_type,
	COUNT(*) AS total
FROM analytics_events ae
GROUP BY event_type
ORDER BY total DESC;

-- 3
SELECT 
	referrer AS analytics_referrer,
	COUNT(*) AS total_events, 
	ROUND(AVG(duration_ms), 1) AS avg_duration_ms
FROM analytics_events ae
GROUP BY referrer
ORDER BY total_events DESC;

-- 4

SELECT 
	COUNT(*) AS total_views,
	MIN(duration_ms) AS min_ms,
	MAX(duration_ms) AS max_ms,
	ROUND(AVG(duration_ms), 1) AS avg_ms,
	SUM(duration_ms) AS total_ms
FROM analytics_events ae
WHERE event_type = 'PROJECT_VIEW';

-- 5
SELECT 
	p.id, p.slug AS project,
	COUNT(e.id) AS total_views
FROM projects p
LEFT JOIN analytics_events e ON e.project_id = p.id
AND e.event_type = 'PROJECT_VIEW'
GROUP BY p.id, p.slug
ORDER BY total_views DESC, p.id ASC;

-- 6 
SELECT
	a.search_term AS analytics_search_term,
	COUNT(*) AS total_searches
FROM analytics_events a
WHERE event_type = 'SEARCH_CTRL_K' AND a.search_term IS NOT NULL
GROUP BY a.search_term
ORDER BY total_searches DESC;

