DROP TABLE IF EXISTS case_study_sections;
DROP TABLE IF EXISTS project_adrs;

CREATE TABLE case_study_sections (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    project_id BIGINT NOT NULL,
    section_type ENUM('PROBLEM', 'SOLUTION', 'ARCHITECTURE', 'IMPACT') NOT NULL,
    heading VARCHAR(150) NOT NULL,
    content TEXT NOT NULL,
    display_order SMALLINT NOT NULL DEFAULT 0,
    CONSTRAINT fk_sections_project FOREIGN KEY (project_id)
    REFERENCES projects(id) ON DELETE CASCADE,
    CONSTRAINT uq_project_section UNIQUE (project_id, section_type)
);

CREATE TABLE project_adrs(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    project_id BIGINT NOT NULL,
    title VARCHAR(150) NOT NULL,
    decision TEXT NOT NULL,
    tradeoff TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_adrs_project FOREIGN KEY (project_id)
    REFERENCES projects(id) ON DELETE CASCADE
);

INSERT INTO case_study_sections(project_id, section_type, heading, content, display_order)
VALUES
    (1, 'PROBLEM', 'Gestão de Extensão Universitária', 'Centralizar e padronizar o acompanhamento de projetos de extensão na parceria NERDS + PREX/UFC.', 1),
    (1, 'ARCHITECTURE', 'Arquitetura Limpa & Containers', 'APIs RESTful em Java e Spring Boot com PostgreSQL, migrations versionadas e ambiente padronizado com Docker Compose.', 2),
    (2, 'SOLUTION', 'Engajamento Educacional Full-Stack', 'Desenvolvimento de trilhas, quizzes, ranking, gamificação, mentoria, dashboards e recomendação baseada em IA.', 1),
    (3, 'SOLUTION', 'Módulos de Gestão Operacional', 'Construção de módulos web e APIs RESTful para escala de plantões, financeiro, EPIs, pesquisas, cursos, férias e folgas.', 1),
    (3, 'ARCHITECTURE', 'Upload de Vídeos em Nuvem', 'Integração de upload de vídeos com AWS S3 evitando sobrecarga de armazenamento no servidor da aplicação.', 2),
    (4, 'SOLUTION', 'Marketplace e Chat em tempo Real', 'Perfis públicos, busca por cidade, cupons, notificações e comunicação em tempo real entre prestadores e clientes via WebSocket.', 1);


INSERT INTO project_adrs(project_id, title, decision, tradeoff)
VALUES
    (1, 'Uso de Arquitetura Limpa e Docker Compose', 'Isolar regras de negócio em camadas bem definidas e padronizar serviços em containers Docker.', 'Aumenta um pouco a configuração inicial, mas facilita manutenção e onboarding de novos devs.'),
    (3, 'Armazenamento de vídeos no AWS S3', 'Enviar arquivos de vídeo para object storage no AWS S3 em vez de salvar em disco local do servidor.', 'Exige configuração de credenciais e permissões na nuvem, mas garante escalabilidade e menor uso de disco.'),
    (4, 'Chat em tempo real com WebSocket', 'Usar WebSocket para troca instantânea de mensagens entre clientes e prestadores.', 'Exige gerenciar conexão persistente e reconexão, mas elimina polling HTTP constante.');
