# OmniCart — Admin Service

Microservice responsible for all **admin** operations in the OmniCart platform.

## Port
`8007`

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| GET | /ready | Readiness probe |
| GET | /api/v1/admin/ | List all |
| GET | /api/v1/admin/:id | Get by ID |
| POST | /api/v1/admin/ | Create |
| PUT | /api/v1/admin/:id | Update |
| DELETE | /api/v1/admin/:id | Delete |

## Local Development

```bash
cp .env.example .env
pip install -r requirements.txt
python src/app.py
```

## Docker

```bash
docker build -t omnicart-admin-service:latest .
docker run -p 8007:8007 --env-file .env omnicart-admin-service:latest
```

## Tests

```bash
pytest tests/ -v
```

## Branching Strategy

| Branch | Purpose |
|--------|---------|
| `main` | Production-ready code |
| `dev` | Integration branch |
| `feature/*` | New features |
| `hotfix/*` | Production fixes |
