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
