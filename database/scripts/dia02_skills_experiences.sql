DROP TABLE IF EXISTS skills;
DROP TABLE IF EXISTS experiences;

CREATE TABLE skills(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(60) UNIQUE NOT NULL,
    category ENUM('BACKEND', 'FRONTEND', 'DATABASE', 'DEVOPS', 'ARCHITECTURE') NOT NULL,
    years_experience DECIMAL(3, 1) NOT NULL DEFAULT 0.0 CHECK(years_experience >= 0 AND years_experience <= 50),
    is_core BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO skills (name, category, years_experience, is_core)
VALUES(
    'Java', 'BACKEND', 2.5, true 
);

INSERT INTO skills (name, category, years_experience, is_core)
VALUES(
    'Spring Boot', 'BACKEND', 2.5, true 
);

INSERT INTO skills (name, category, years_experience, is_core)
VALUES(
    'Angular', 'FRONTEND', 2.0, true 
);

INSERT INTO skills(name, category, years_experience, is_core)
VALUES(
    'TypeScript', 'FRONTEND', 2.0, true 
);

INSERT INTO skills (name, category, years_experience, is_core)
VALUES( 'MYSQL', 'DATABASE', 1.0, true );


INSERT INTO skills (name, category, years_experience, is_core)
VALUES( 'PostgreSQL', 'DATABASE', 2.5, true );


INSERT INTO skills (name, category, years_experience, is_core)
VALUES( 'AWS S3', 'DEVOPS', 1.0, true );


INSERT INTO skills (name, category, years_experience, is_core)
VALUES( 'Docker', 'DEVOPS', 2.0, true );

INSERT INTO skills (name, category, years_experience, is_core)
VALUES( 'WebSocket', 'ARCHITECTURE', 1.0, false );

INSERT INTO skills (name, category, years_experience, is_core)
VALUES( 'Arquitetura Limpa', 'ARCHITECTURE', 2.0, true );



CREATE TABLE experiences(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    company VARCHAR(120) NOT NULL,
    role_title VARCHAR(120) NOT NULL,
    location VARCHAR(100),
    start_date DATE NOT NULL,
    end_date DATE,
    summary TEXT NOT NULL,
    CONSTRAINT chk_experience_date CHECK(end_date IS NULL OR end_date >= start_date)
);

INSERT INTO experiences(company, role_title, location, start_date, end_date, summary)
values (
    'DRC - Consultoria em TI',
    'Desenvolvedor Full-Stack',
    'Fortaleza-CE',
    '2026-05-09',
    '2026-10-28',
    'Atuação no desenvolvimento e manutenção de sistemas legados e novos projetos, com foco em performance, escalabilidade e boas práticas de arquitetura de software.'
);

INSERT INTO experiences(company, role_title, location, start_date, end_date, summary)
values (
    'NERDS - UFC',
    'Desenvolvedor Back-end',
    'Russas-CE',
    '2025-03-10',
    '2026-02-28',
    'Atuei no projeto GEX (parceria NERDS + PREX/UFC), focado no gerenciamento de projetos de extensão universitária, aplicando Arquitetura Limpa.'
);

INSERT INTO experiences(company, role_title, location, start_date, end_date, summary)
values (
    'Mais Informa',
    'Desenvolvedor Front-end',
    'Russas-CE',
    '2025-04-03',
    '2025-08-25',
    'Desenvolvi e otimizei a interface web do boletim de notícias semanal com Astro durante 173 horas de atuação voluntária, aplicandorenderização estática focada em performance'
);

INSERT INTO experiences(company, role_title, location, start_date, end_date, summary)
values (
    'BEMORE',
    'Desenvolvedor Front-end',
    'Fortaleza-CE',
    '2023-02-12',
    '2023-10-27',
    'Desenvolvi interfaces de usuário, landing pages e componentes em Single Page Applications (SPA) B2B com React, TypeScript e React Hooks a partir de protótipos no Figma, garantindo usabilidade e responsividade'
);
