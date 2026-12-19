# Employee Management – DevSecOps Project

A simple three-tier employee CRUD application used to demonstrate an end-to-end DevSecOps workflow.

## Stack

- Frontend: React + Vite, served by Nginx
- Backend: Python + FastAPI + SQLAlchemy
- Database: PostgreSQL
- Containers: Docker CLI (no Docker Compose)

## Application API

- `GET /health` – backend/database health check
- `GET /api/employees/` – list employees
- `POST /api/employees/` – create employee
- `GET /api/employees/{id}` – get employee
- `PUT /api/employees/{id}` – update employee
- `DELETE /api/employees/{id}` – delete employee

## Local run with Docker CLI

Run commands from the repository root.

### 1. Create a network and volume

```bash
docker network create employee-network
docker volume create employee-postgres-data
```

### 2. Start PostgreSQL

```bash
docker run -d --name employee-db --network employee-network \
  --restart unless-stopped \
  -e POSTGRES_DB=employee_db \
  -e POSTGRES_USER=employee_user \
  -e POSTGRES_PASSWORD=local_dev_password \
  -v employee-postgres-data:/var/lib/postgresql/data \
  postgres:17-alpine
```

Wait for readiness:

```bash
docker exec employee-db pg_isready -U employee_user -d employee_db
```

### 3. Build and run backend

```bash
docker build -t employee-backend:v1 ./backend

docker run -d --name employee-backend --network employee-network \
  --restart unless-stopped \
  -e DATABASE_URL='postgresql+psycopg://employee_user:local_dev_password@employee-db:5432/employee_db' \
  -p 8000:8000 employee-backend:v1
```

Check:

```bash
curl http://localhost:8000/health
```

### 4. Build and run frontend

```bash
docker build -t employee-frontend:v1 ./frontend

docker run -d --name employee-frontend --network employee-network \
  --restart unless-stopped -p 8080:80 employee-frontend:v1
```

Open `http://localhost:8080`.

API docs: `http://localhost:8000/docs`.

## Important notes

- The password in these commands is a local-only example. Never reuse it in Azure.
- This starter project does not yet include authentication/authorization.
- The current API uses SQLAlchemy `create_all` for local convenience. Add Alembic migrations before production.
- Before production, add tests, dependency lock files, non-root container users, security scanning, managed PostgreSQL, TLS, Key Vault-backed secrets, backups, network restrictions and monitoring.
- The `backend/tests` folder contains a placeholder test; meaningful API tests will be added in the CI implementation stage.
