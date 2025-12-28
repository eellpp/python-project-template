from fastapi.testclient import TestClient

from project_template.application import app

client = TestClient(app)


def test_healthcheck_returns_ok() -> None:
    response = client.get("/health")

    assert response.status_code == 200
    assert response.json() == {"status": "ok"}


def test_create_item_round_trip() -> None:
    payload = {
        "name": "Example Item",
        "description": "Used in API tests",
        "price": 12.5,
        "in_stock": True,
    }

    response = client.post("/items", json=payload)

    assert response.status_code == 201
    assert response.json() == payload
