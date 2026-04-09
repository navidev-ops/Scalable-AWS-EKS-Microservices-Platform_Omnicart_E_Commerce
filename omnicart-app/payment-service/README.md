# OmniCart — Payment Service

Microservice responsible for all **payment** operations in the OmniCart platform.

## Port
`8005`

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| GET | /ready | Readiness probe |
| GET | /api/v1/payment/ | List all |
| GET | /api/v1/payment/:id | Get by ID |
| POST | /api/v1/payment/ | Create |
| PUT | /api/v1/payment/:id | Update |
| DELETE | /api/v1/payment/:id | Delete |

## Local Development

```bash
cp .env.example .env
pip install -r requirements.txt
python src/app.py
```

## Docker

```bash
docker build -t omnicart-payment-service:latest .
docker run -p 8005:8005 --env-file .env omnicart-payment-service:latest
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
