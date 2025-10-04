# Architecture (High‑level)

- **Client**: Chrome Extension (MV3, side panel). Uses on‑device Built‑in AI:
  - Prompt: converts TA facts → structured JSON + short bullets
  - Summarizer: TL;DR of the current page
  - Translator: EN↔PT for the trade note
- **Server (optional)**: FastAPI for:
  - `/ohlcv` (yfinance with brapi fallback)
  - `/ta/snapshot` (pandas‑ta: RSI/MACD/EMA50/200/Stoch/ATR)
  - `/backtest/basic` (RSI reversion or EMA crossover)
  - Caching (TTL 12h), metrics (`/metrics`), logs
- **Hybrid eligibility**: `/rationale_audit` calling **Gemini Developer API** / **Firebase AI Logic** (justify server need: caching, compliance, backtests).
- **Security/Privacy**: local‑first; no PII; strict CORS.
