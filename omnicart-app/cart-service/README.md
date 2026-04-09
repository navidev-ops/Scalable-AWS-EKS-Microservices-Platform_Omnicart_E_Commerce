# OmniCart — Cart Service

Microservice responsible for all **cart** operations in the OmniCart platform.

## Port
`8003`

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| GET | /ready | Readiness probe |
| GET | /api/v1/cart/ | List all |
| GET | /api/v1/cart/:id | Get by ID |
| POST | /api/v1/cart/ | Create |
| PUT | /api/v1/cart/:id | Update |
| DELETE | /api/v1/cart/:id | Delete |

## Local Development

```bash
cp .env.example .env
pip install -r requirements.txt
python src/app.py
```

## Docker

```bash
docker build -t omnicart-cart-service:latest .
docker run -p 8003:8003 --env-file .env omnicart-cart-service:latest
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
