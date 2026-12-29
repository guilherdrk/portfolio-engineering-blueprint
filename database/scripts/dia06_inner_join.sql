-- 1 

SELECT 
	p.slug AS projects_slug,
	p.title AS project_title,
	a.title AS adr_title,
	a.decision AS adr_decision
FROM projects p 
INNER JOIN project_adrs a ON a.project_id = p.id
ORDER BY p.id ASC;


-- 2

SELECT 
	p.slug AS projects,
	css.section_type AS case_study_sections_Type,
	css.heading AS case_study_sections_heading,
	css.display_order AS case_stury_sections_display_order
FROM projects p
INNER JOIN case_study_sections css ON css.project_id = p.id
WHERE p.slug = 'gex'
ORDER BY css.display_order ASC;

-- 3
SELECT
	p.slug AS project_slug,
	s.name AS skill_name,
	s.category AS skill_category,
	ps.usage_context AS project_skill_usage_context	
FROM projects p 
INNER JOIN project_skills ps ON ps.project_id = p.id
INNER JOIN skills s ON s.id = ps.skill_id 
ORDER BY p.slug ASC, s.name ASC;

-- 4
SELECT
	p.slug AS projects_slug,
	s.name AS skills_name,
	ps.usage_context  AS project_skills_usage_context
FROM projects p 
INNER JOIN project_skills ps ON ps.project_id = p.id
INNER JOIN skills s ON s.id = ps.skill_id 
WHERE ps.is_highlight = TRUE
ORDER BY p.id ASC, s.name ASC;

-- 5
SELECT
	p.id AS projects_id,
	p.slug AS projects_slug,
	p.title AS projects_title,
	ps.usage_context  AS project_skills_usage_context
FROM projects p 
INNER JOIN project_skills ps ON ps.project_id  = p.id
INNER JOIN skills s ON s.id = ps.skill_id
WHERE s.name = 'Docker'
ORDER BY p.id ASC, p.title ASC;

-- 6
SELECT DISTINCT 
	p.id AS projects_id,
	p.slug AS projects_slug,
	p.title AS projects_title
FROM projects p 
INNER JOIN project_skills ps ON ps.project_id = p.id
INNER JOIN skills s ON s.id = ps.skill_id 
WHERE s.name IN ('Java', 'Spring Boot')
ORDER BY p.id ASC;

