# OmniCart — User Service

Microservice responsible for all **user** operations in the OmniCart platform.

## Port
`8001`

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| GET | /ready | Readiness probe |
| GET | /api/v1/user/ | List all |
| GET | /api/v1/user/:id | Get by ID |
| POST | /api/v1/user/ | Create |
| PUT | /api/v1/user/:id | Update |
| DELETE | /api/v1/user/:id | Delete |

## Local Development

```bash
cp .env.example .env
pip install -r requirements.txt
python src/app.py
```

## Docker

```bash
docker build -t omnicart-user-service:latest .
docker run -p 8001:8001 --env-file .env omnicart-user-service:latest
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
