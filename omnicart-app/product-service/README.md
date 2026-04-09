# OmniCart — Product Service

Microservice responsible for all **product** operations in the OmniCart platform.

## Port
`8002`

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| GET | /ready | Readiness probe |
| GET | /api/v1/product/ | List all |
| GET | /api/v1/product/:id | Get by ID |
| POST | /api/v1/product/ | Create |
| PUT | /api/v1/product/:id | Update |
| DELETE | /api/v1/product/:id | Delete |

## Local Development

```bash
cp .env.example .env
pip install -r requirements.txt
python src/app.py
```

## Docker

```bash
docker build -t omnicart-product-service:latest .
docker run -p 8002:8002 --env-file .env omnicart-product-service:latest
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
