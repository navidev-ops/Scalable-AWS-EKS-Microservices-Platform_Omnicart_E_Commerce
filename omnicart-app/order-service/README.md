# OmniCart — Order Service

Microservice responsible for all **order** operations in the OmniCart platform.

## Port
`8004`

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| GET | /ready | Readiness probe |
| GET | /api/v1/order/ | List all |
| GET | /api/v1/order/:id | Get by ID |
| POST | /api/v1/order/ | Create |
| PUT | /api/v1/order/:id | Update |
| DELETE | /api/v1/order/:id | Delete |

## Local Development

```bash
cp .env.example .env
pip install -r requirements.txt
python src/app.py
```

## Docker

```bash
docker build -t omnicart-order-service:latest .
docker run -p 8004:8004 --env-file .env omnicart-order-service:latest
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
