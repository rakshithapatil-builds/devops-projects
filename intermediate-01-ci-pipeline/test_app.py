# Simple test - we will run app and check it in CI
def test_app_file_exists():
    with open("app.py") as f:
        content = f.read()
        assert "Hello from CI Pipeline App" in content
        assert "5000" in content
    print("Test PASSED - app.py has correct content")
