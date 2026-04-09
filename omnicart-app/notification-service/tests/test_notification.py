"""
OmniCart - Notification Service Unit Tests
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
    assert data["service"] == "notification-service"


def test_ready_check(client):
    response = client.get("/ready")
    assert response.status_code == 200


def test_list_notifications(client):
    response = client.get("/api/v1/notification/")
    assert response.status_code == 200
    data = response.get_json()
    assert "data" in data


def test_create_notification(client):
    response = client.post(
        "/api/v1/notification/",
        json={"name": "test_notification"},
        content_type="application/json"
    )
    assert response.status_code == 201


def test_create_notification_no_body(client):
    response = client.post("/api/v1/notification/")
    assert response.status_code == 400
