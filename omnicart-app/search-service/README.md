# OmniCart — Search Service

Microservice responsible for all **search** operations in the OmniCart platform.

## Port
`8008`

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| GET | /ready | Readiness probe |
| GET | /api/v1/search/ | List all |
| GET | /api/v1/search/:id | Get by ID |
| POST | /api/v1/search/ | Create |
| PUT | /api/v1/search/:id | Update |
| DELETE | /api/v1/search/:id | Delete |

## Local Development

```bash
cp .env.example .env
pip install -r requirements.txt
python src/app.py
```

## Docker

```bash
docker build -t omnicart-search-service:latest .
docker run -p 8008:8008 --env-file .env omnicart-search-service:latest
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
