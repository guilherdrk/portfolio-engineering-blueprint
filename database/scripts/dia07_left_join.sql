-- 1 
SELECT 
	p.id AS project_id,
	p.slug AS project_slug,
	p.title AS project_title,
	a.title AS adr_title
FROM projects p
LEFT JOIN project_adrs a 
	ON a.project_id = p.id
	ORDER BY p.id ASC;

-- 2
SELECT 
	p.id AS project_id,
	p.slug AS project_slug,
	p.title AS project_title,
	COALESCE(a.title, 'sem ADR cadastrado') AS adr_title
FROM projects p
LEFT JOIN project_adrs a 
	ON a.project_id = p.id
	ORDER BY p.id ASC;

-- 3
SELECT 
	p.id AS project_id,
	p.slug AS project_slug,
	p.title AS project_title
FROM projects p 
LEFT JOIN project_adrs a ON a.project_id = p.id
WHERE a.id IS NULL;

-- 4
SELECT 
	s.id AS skill_id,
	s.name AS skill_name,
	s.category AS skill_category
FROM skills s 
LEFT JOIN project_skills ps ON ps.skill_id  = s.id
WHERE ps.skill_id IS NULL;

-- 5 

-- 5a - versão bugada retorna apenas duas linhas
SELECT 
	p.id AS project_id,
	p.slug AS project_slug,
	css.heading AS architecture_heading
FROM projects p 
LEFT JOIN case_study_sections css ON css.project_id = p.id 
WHERE css.section_type = 'ARCHITECTURE';


-- 5b - versão correta retorna 4 linhas sendo duas com architecture_heading NULL
SELECT 
	p.id AS project_id,
	p.slug AS project_slug,
	css.heading AS architecture_heading
FROM projects p 
LEFT JOIN case_study_sections css ON css.project_id = p.id 
AND css.section_type = 'ARCHITECTURE';

