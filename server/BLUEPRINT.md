# Server Blueprint (FastAPI — docs only)

**Endpoints**: `/health`, `/ohlcv`, `/ta/snapshot`, `/backtest/basic`, `/metrics`, `/rationale_audit` (Hybrid).

**Policies**
- Cache OHLCV (TTL 12h); rate‑limit 60 req/min/IP
- Strict CORS: dashboard origin + `chrome-extension://<ID>`
- Logs JSON with latency and request IDs; no PII

**Notes**
- `/rationale_audit` uses Gemini Developer API or Firebase AI Logic for Hybrid award eligibility.
- RUNBOOK documents minimal deployment for the demo.
