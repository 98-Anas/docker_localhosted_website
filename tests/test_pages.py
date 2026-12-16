"""Every page route renders its template."""
import re
from pathlib import Path

import pytest

from app import app

ROUTES = re.findall(r"@app\.route\('([^']+)'\)", (Path(__file__).parents[1] / "app.py").read_text())


@pytest.mark.parametrize("path", ROUTES)
def test_page_renders(path):
    response = app.test_client().get(path)
    assert response.status_code == 200
    assert b"<html" in response.data.lower()


def test_static_files_are_served():
    response = app.test_client().get("/static/favicon.ico")
    assert response.status_code == 200
