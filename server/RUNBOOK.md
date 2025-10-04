# Runbook (Demo environment — docs only)

## Goals
Provide a judge‑friendly demo without secrets or paid resources.

## Minimal steps (once code exists)
- Set env vars for data source keys (optional) and CORS origins
- Start server with a single process (uvicorn) and small cache
- Expose `/health`, `/ohlcv`, `/ta/snapshot`, `/backtest/basic`, `/metrics`
- Provide a public URL and confirm response times (<1.5s first paint path)

## Observability
- Logs JSON (request_id, path, status, dur_ms)
- `/metrics` for p50/p95 latencies
