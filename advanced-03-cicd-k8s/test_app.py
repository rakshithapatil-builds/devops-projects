def test_app_file_exists():
    with open("app.py") as f:
        content = f.read()
    assert "Hello from CI/CD" in content
    assert "Flask" in content
