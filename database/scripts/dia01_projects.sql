DROP TABLE IF EXISTS projects;

CREATE TABLE projects (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    slug VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(150) NOT NULL,
    company_or_context VARCHAR(150) NOT NULL,
    short_summary VARCHAR(300) NOT NULL,
    my_role TEXT,
    visibility_type ENUM('PUBLIC', 'PRIVATE_NDA') NOT NULL DEFAULT 'PRIVATE_NDA',
    featured BOOLEAN NOT NULL DEFAULT FALSE,
    display_order SMALLINT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO projects (slug, title, company_or_context, short_summary, my_role, visibility_type, featured, display_order)
VALUES
(
    'gex',
    'o projeto GEX (parceria NERDS + PREX/UFC)',
    'NERDS Núcleo Especializado em Reengenharia e Desenvolvimento de Software',
    'Desenvolvi e mantive APIs RESTful escaláveis em Java, Spring Boot e PostgreSQL (com Database Migrations) no projeto GEX (parceria
    NERDS + PREX/UFC), focado no gerenciamento de projetos de extensão universitária, aplicando Arquitetura Limpa.',
    'Desenvolvedor Back-end',
    'PRIVATE_NDA', 
    FALSE,
    1
);
INSERT INTO projects (slug, title, company_or_context, short_summary, my_role, visibility_type, featured, display_order)
VALUES
(
    'Flow',
    'Plataforma Educacional',
    'Flow - Funcionalidades Full-Stack',
    'Desenvolvieevoluífuncionalidadesfull-stackincluindotrilhas,quizzes,ranking,gamificação,mentoria,
    comunidade, dashboards de desempenho, recuperação de senha e recomendação baseada em IA',
    'Desenvolvedor Full-stack',
    'PRIVATE_NDA', 
    FALSE,
    2
);
INSERT INTO projects (slug, title, company_or_context, short_summary, my_role, visibility_type, featured, display_order)
VALUES
(
    'Olho-VIP',
    'Gestão Operacional e Terceirização de Serviços',
    'Construção de módulos web e APIs RESTful ',
    'Construí módulos web e APIs RESTful para escala de plantões, financeiro,
    pesquisas, cursos, EPIs, férias e folgas, com integração de upload de vídeos ao AWS S3.',
    'Desenvolvedor Full-stack',
    'PRIVATE_NDA', 
    FALSE,
    3
);
INSERT INTO projects (slug, title, company_or_context, short_summary, my_role, visibility_type, featured, display_order)
VALUES
(
    'TrampoUp',
    'Marketplace de Serviços',
    'Implementei perfis públicos, localização',
    'Implementei perfis públicos, localização, busca por cidade, gamificação, notificações, cupons,
    comunidades e chat em tempo real via WebSocket para conectar prestadores e clientes.',
    'Desenvolvedor Full-stack',
    'PRIVATE_NDA', 
    FALSE,
    4
);
