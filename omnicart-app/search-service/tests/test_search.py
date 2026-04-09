"""
OmniCart - Search Service Unit Tests
"""

import pytest
from src.app import create_app


@pytest.fixture
def client():
    app = create_app()
    app.config["TESTING"] = True
    with app.test_client() as client:
        yield client


def test_health_check(client):
    response = client.get("/health")
    assert response.status_code == 200
    data = response.get_json()
    assert data["status"] == "healthy"
    assert data["service"] == "search-service"


def test_ready_check(client):
    response = client.get("/ready")
    assert response.status_code == 200


def test_list_searchs(client):
    response = client.get("/api/v1/search/")
    assert response.status_code == 200
    data = response.get_json()
    assert "data" in data


def test_create_search(client):
    response = client.post(
        "/api/v1/search/",
        json={"name": "test_search"},
        content_type="application/json"
    )
    assert response.status_code == 201


def test_create_search_no_body(client):
    response = client.post("/api/v1/search/")
    assert response.status_code == 400
