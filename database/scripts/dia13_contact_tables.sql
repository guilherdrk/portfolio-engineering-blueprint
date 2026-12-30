DROP TABLE IF EXISTS message_status_history;
DROP TABLE IF EXISTS contact_messages;

CREATE TABLE contact_messages (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    sender_name VARCHAR(120) NOT NULL,
    sender_email VARCHAR(180) NOT NULL,
    inquiry_type ENUM('JOB_OFFER', 'FREELANCE', 'NETWORKING') NOT NULL,
    message TEXT NOT NULL,
    status ENUM('NEW', 'READ', 'REPLIED', 'ARCHIVED') NOT NULL DEFAULT 'NEW',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE message_status_history (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    message_id BIGINT NOT NULL,
    old_status ENUM('NEW', 'READ', 'REPLIED', 'ARCHIVED') NOT NULL,
    new_status ENUM('NEW', 'READ', 'REPLIED', 'ARCHIVED') NOT NULL,
    changed_by VARCHAR(80) NOT NULL,
    note VARCHAR(255) NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_history_message
        FOREIGN KEY (message_id)
        REFERENCES contact_messages(id)
        ON DELETE CASCADE,

    CONSTRAINT chk_status_changed
        CHECK (old_status <> new_status)
);


INSERT INTO contact_messages (sender_name, sender_email, inquiry_type, message)
VALUES
    (
        'Marina Oliveira',
        'marina.oliveira@exemplo.com',
        'JOB_OFFER',
        'Olá! Vi seus projetos com Java e Spring Boot e gostaria de conversar sobre uma oportunidade de Desenvolvedor Full-Stack.'
    ),
    (
        'Carlos Eduardo Mendes',
        'carlos.mendes@exemplo.com',
        'FREELANCE',
        'Boa tarde! Preciso de uma aplicação web sob medida para gestão de pedidos e relatórios. Teria disponibilidade para um orçamento?'
    ),
    (
        'Rafael Souza',
        'rafael.souza@exemplo.com',
        'NETWORKING',
        'E aí! Curti bastante o seu portfólio e a forma como você estruturou o banco de dados. Bora trocar uma ideia qualquer dia.'
    );