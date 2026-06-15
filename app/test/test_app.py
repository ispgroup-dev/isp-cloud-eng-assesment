from app.app import app


def test_health_endpoint():
    client = app.test_client()
    response = client.get("/")

    assert response.status_code == 200
    assert response.json["status"] == "ok"


def test_version_endpoint():
    client = app.test_client()
    response = client.get("/version")

    assert response.status_code == 200
    assert response.json["version"] == "1.0.0"