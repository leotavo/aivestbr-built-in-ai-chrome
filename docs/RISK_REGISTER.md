# Risk Register

| ID | Risk | Likelihood | Impact | Mitigation |
|---:|------|------------|--------|------------|
| R1 | Data source rate‑limit | M | M | Cache 12h, fallback provider |
| R2 | CORS misconfig | M | H | Strict whitelist by env; tests early |
| R3 | On‑device model latency | L | M | Short prompts + JSON schema |
| R4 | Deadline pressure | M | H | Scope MVP; defer nice‑to‑haves |
