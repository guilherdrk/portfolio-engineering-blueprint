# Banco de Dados — MySQL 8 (Fase 1)

Aqui ficam os scripts SQL que você vai escrever do Zero ao Avançado (Dias 01 a 14).

## Comandos Rápidos (a partir de Sábado, 19/12)

1. **Subir o MySQL 8 no Docker** (rodar dentro da pasta `portfolio/`):
   ```powershell
   docker compose up -d
   ```

2. **Conferir se o container está saudável (`healthy`):**
   ```powershell
   docker compose ps
   ```

3. **Abrir o terminal interativo do MySQL direto no banco `portfolio_db`:**
   ```powershell
   docker exec -it portfolio-mysql mysql -u portfolio -pportfolio_dev_password portfolio_db
   ```

4. **Executar um arquivo `.sql` que você escreveu em `database/scripts/` (preservando acentos UTF-8):**
   ```powershell
   docker exec portfolio-mysql mysql --default-character-set=utf8mb4 -u portfolio -pportfolio_dev_password portfolio_db -e "SOURCE /scripts/dia01_projects.sql;"
   ```
   *(Ou conecte no **DBeaver** em `localhost:3306`, banco `portfolio_db`, usuário `portfolio`, senha `portfolio_dev_password`.)*

> **Dica:** Se preferir interface visual além do terminal, você pode conectar o **DBeaver** ou a extensão **Database Client / SQLTools** do VS Code em `localhost:3306`, banco `portfolio_db`, usuário `portfolio`, senha `portfolio_dev_password`.
