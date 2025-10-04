# Test Plan

## Acceptance (DoD)
- [ ] VALE3 / PETR4 / ITUB4 load 6m/1d with no errors
- [ ] Signal consistent and AI explanation returns **valid JSON** in <1.5s
- [ ] Export JSON/CSV works
- [ ] Backtest basic <3s for 6 months
- [ ] EN/PT toggle visible and functional

## Latency
- Measure p50/p95 for `/ohlcv` and `/ta/snapshot`
- Measure on‑device Prompt turnaround time

## Automation Roadmap

### server/
- **Milestone 1 — Lint and tooling foundation (Week 1–2 after endpoints)**: publish `requirements-dev.txt` with lint/test dependencies (`pytest`, `pytest-asyncio`, `ruff`, `mypy`, `black`) and verify they run cleanly locally.
- **Milestone 2 — API smoke coverage (Week 2–3)**: add reusable `pytest` fixtures with synthetic data and create smoke tests for `/health`, `/ohlcv`, and `/ta/snapshot`; target completion in the same sprint as the beta release.
- **Milestone 3 — Technical analysis regression suite (Pre-Devpost submission)**: validate RSI, MACD, EMA calculations and backtest flows with tolerance checks and known regression cases; publish coverage artifacts in CI.

### extension/
- **Milestone 1 — Front-end linting/tooling (Week 1 after first functional component)**: configure `pnpm` with shared `eslint` + `prettier` presets and enforce a zero-warning baseline.
- **Milestone 2 — Component/unit tests (Next sprint)**: enable `vitest` and `@testing-library` for TA utilities and side-panel components, mocking Built-in AI responses to keep tests deterministic.
- **Milestone 3 — Optional end-to-end validation (Before public launch)**: evaluate Playwright for critical flows (EN/PT toggle, snapshot generation, export) and document the go/no-go decision.

### CI synchronisation
- Enable a dedicated job in `.github/workflows/ci.yml` when each milestone is complete (see `docs/issues/BL-002.md`).
- Re-run `act pull_request` and `act push` locally after enabling new jobs to keep local and GitHub Actions behaviour aligned.
- Log results, gaps, and follow-ups in `docs/issues/BL-002.md` (or `docs/DEVLOG.md` if needed) so the backlog stays current.
