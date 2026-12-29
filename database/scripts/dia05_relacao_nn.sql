DROP TABLE IF EXISTS project_skills;

CREATE TABLE project_skills(
    project_id BIGINT NOT NULL,
    skill_id BIGINT NOT NULL,
    usage_context VARCHAR(120),
    is_highlight BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (project_id, skill_id),
    CONSTRAINT fk_ps_project FOREIGN KEY (project_id)
    REFERENCES projects(id) ON DELETE CASCADE,
    CONSTRAINT fk_ps_skill FOREIGN KEY (skill_id)
    REFERENCES skills(id) ON DELETE CASCADE
);

INSERT INTO project_skills(project_id, skill_id, usage_context, is_highlight)
VALUES 
    (1, 1, 'Backend REST', TRUE),
    (1, 2, 'APIs escaláveis', TRUE),
    (1, 6, 'Banco Relacional', FALSE),
    (1, 8, 'Containers dev/deploy', TRUE),
    (1, 10, 'isolamento de domínio', TRUE),
    (2, 1, 'Backend educacional', TRUE),
    (2, 2, 'Trilhas e gamificação', TRUE),
    (2, 3, 'Dashboards e quizzes', TRUE),
    (2, 4, 'Tipagem frontend', FALSE),
    (2, 6, 'Persistencia', FALSE),
    (2, 8, 'Ambiente Docker', FALSE),
    (3, 1, 'Regras operacionais', TRUE),
    (3, 2, 'APIs plantões/financeiro', TRUE),
    (3, 3, 'Módulos web operacionais', TRUE),
    (3, 4, 'Tipagem frontend', FALSE),
    (3, 6, 'Persistencia operacional', FALSE),
    (3, 7, 'Upload de vídeos', TRUE),
    (4, 1, 'Backend marketplace', TRUE),
    (4, 2, 'Cupons e noficicações', TRUE),
    (4, 3, 'Busca por cidade e perfis', TRUE),
    (4, 4, 'Tipagem frontend', FALSE),
    (4, 6, 'Persistência marketplace', FALSE),
    (4, 8, 'Ambiente Docker', FALSE),
    (4, 9, 'Chat em tempo real', TRUE);
