# OmniCart — Notification Service

Microservice responsible for all **notification** operations in the OmniCart platform.

## Port
`8006`

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| GET | /ready | Readiness probe |
| GET | /api/v1/notification/ | List all |
| GET | /api/v1/notification/:id | Get by ID |
| POST | /api/v1/notification/ | Create |
| PUT | /api/v1/notification/:id | Update |
| DELETE | /api/v1/notification/:id | Delete |

## Local Development

```bash
cp .env.example .env
pip install -r requirements.txt
python src/app.py
```

## Docker

```bash
docker build -t omnicart-notification-service:latest .
docker run -p 8006:8006 --env-file .env omnicart-notification-service:latest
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
