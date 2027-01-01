# Engineering Blueprint — Portfólio Full-Stack

Portfólio pessoal e plataforma de engenharia construída ponta a ponta com **MySQL 8**, **Java 21 + Spring Boot** e **Angular moderno**, apresentando os projetos reais da minha trajetória (*Flow*, *Olho VIP*, *TrampoUp* e *GEX*) no formato de **Engineering Case Studies**, com busca rápida (`Ctrl+K`), telemetria real da API, inbox de contato com auditoria transacional e painel administrativo protegido por JWT.

---

## Arquitetura do Sistema

```mermaid
flowchart LR
    FE["Angular Moderno (Bento Grid, Ctrl+K, /admin JWT)"] -->|HTTP REST / JSON| BE["Java 21 + Spring Boot (REST, Flyway, JPA, Security/JWT)"]
    BE -->|JDBC| DB[("MySQL 8.4 Docker (3FN, Índices, ACID)")]
```

### Principais Funcionalidades Planejadas
- **Engineering Case Studies:** Apresentação estruturada de sistemas reais (*Flow*, *Olho VIP*, *TrampoUp*, *GEX*) com alternância entre visão de produto e decisões arquiteturais (ADRs) + skills contextuais (relação `N:N`).
- **Command Palette (`Ctrl+K`):** Busca instantânea por projetos e tecnologias alimentada por RxJS (`debounceTime` + `switchMap`) e API REST.
- **Analytics & Telemetria First-Party:** Registro de visualizações, aberturas de ADR e buscas, com dashboard analítico alimentado por queries SQL (agregações, CTEs, Window Functions e índices compostos).
- **Inbox de Contato com Auditoria:** Envio de mensagens validado com gestão de status (`NEW → READ → REPLIED → ARCHIVED`) e histórico transacional (ACID / `@Transactional`).
- **Backoffice `/admin`:** Área administrativa *lazy-loaded* protegida por Spring Security + JWT + Guards/Interceptors no Angular.

---

## Stack Técnica

| Camada | Tecnologias |
| :--- | :--- |
| **Banco de Dados** | MySQL 8.4, Modelagem Relacional (1:N, N:N, 3FN), Índices B-Tree, `EXPLAIN`, CTEs, Window Functions, Transações ACID, Flyway |
| **Backend** | Java 21 LTS, Spring Boot 3, Spring Data JPA, Bean Validation, Spring Security + JWT, JUnit 5, Mockito, OpenAPI/Swagger |
| **Frontend** | Angular moderno (Standalone Components, Signals, Control Flow `@if`/`@for`, RxJS, Typed Reactive Forms, Functional Guards/Interceptors, `OnPush`) |
| **Infraestrutura** | Docker, Docker Compose, Multi-stage Builds |

---

## Status de Desenvolvimento

- [x] **Fase 1 — Banco de Dados (MySQL 8):** Modelagem relacional (`projects`, `skills`, `experiences`, `case_study_sections`, `project_adrs`, `project_skills`, `analytics_events`, `contact_messages`, `message_status_history`), `JOIN`s, agregações, `HAVING`, CTEs, Window Functions, índices compostos + `EXPLAIN` e Transações ACID *(100% concluída!)*
- [ ] **Fase 2 — Backend (Java 21 + Spring Boot):** API REST, Flyway, JPA/DTOs, correção de N+1, `@Transactional`, JWT e Testes Automatizados
- [ ] **Fase 3 — Frontend (Angular Moderno):** Interface *Engineering Blueprint* (Dark + Bento Grid), Case Studies, `Ctrl+K` e Formulário de Contato
- [ ] **Fase 4 — Produção:** Painel `/admin`, `OnPush`/`@defer`, Testes no Angular e Orquestração Full-Stack via Docker Compose

---

## Estrutura do Repositório

```text
portfolio/
├── docker-compose.yml       # Orquestração local (MySQL 8.4)
├── .env.example             # Modelo de variáveis de ambiente
├── database/
│   ├── README.md            # Comandos rápidos para execução dos scripts
│   └── scripts/             # Scripts SQL de modelagem, consultas, CTEs, Window Functions e EXPLAIN
├── backend/                 # API Java 21 + Spring Boot (Fase 2)
└── frontend/                # Aplicação Angular moderna (Fase 3)
```

---

## Como Rodar Localmente (MySQL 8 via Docker)

1. **Configure as variáveis de ambiente:**
   ```powershell
   Copy-Item .env.example .env
   ```

2. **Suba o banco de dados MySQL 8.4:**
   ```powershell
   docker compose up -d
   docker compose ps
   ```

3. **Execute os scripts SQL** (veja instruções detalhadas em [`database/README.md`](./database/README.md)):
   ```powershell
   docker exec portfolio-mysql mysql --default-character-set=utf8mb4 -u portfolio -pportfolio_dev_password portfolio_db -e "SOURCE /scripts/dia01_projects.sql;"
   ```

---

## Autor

**Guilherme Messias Silva** — Desenvolvedor Full-Stack (Java, Spring Boot, Angular, TypeScript)
- LinkedIn: [linkedin.com/in/guilherme-messias-silva-80ab93248](https://linkedin.com/in/guilherme-messias-silva-80ab93248)
- GitHub: [github.com/guilherdrk](https://github.com/guilherdrk)
