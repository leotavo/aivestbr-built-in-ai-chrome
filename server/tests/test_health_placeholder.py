"""Placeholder tests to keep backend CI green until endpoints exist."""

import pytest


@pytest.mark.skip(
    reason="FastAPI endpoints are not implemented yet; placeholder for future smoke tests."
)
def test_health_endpoint_placeholder() -> None:
    """Skip until the FastAPI `/health` endpoint is available."""
    assert True
