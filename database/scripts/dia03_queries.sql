-- 1
SELECT name, category, years_experience
FROM skills
WHERE is_core = true
ORDER BY years_experience DESC, name ASC;

-- 2
SELECT name, category
FROM skills
WHERE category IN ('BACKEND', 'DATABASE')
ORDER BY name ASC;

-- 3
SELECT name, years_experience 
FROM skills
WHERE years_experience BETWEEN 1.0 AND 2.0
ORDER BY name ASC;

-- 4
SELECT name, category, years_experience
FROM skills
WHERE category IN ('FRONTEND', 'DEVOPS') AND years_experience >= 2.0;

-- 5
SELECT id, slug, title
FROM projects
WHERE title LIKE '%API%'
OR short_summary LIKE '%API%';  

--6
SELECT company, role_title, start_date, end_date
FROM experiences
WHERE start_date >= '2025-01-01'
ORDER BY start_date DESC;

--7a
SELECT company, role_title, location, start_date, end_date FROM experiences
WHERE end_date IS NULL;

--7b
SELECT company, role_title, location, start_date, end_date FROM experiences
WHERE end_date IS NOT NULL AND location LIKE '%FORTALEZA%';

--8a
SELECT id, name, category
FROM skills
ORDER BY id ASC
LIMIT 3;

--8b
SELECT id, name, category
FROM skills
ORDER BY id ASC
LIMIT 3 OFFSET 3;