# AIvestBR Sidekick — Chrome Built‑in AI (Devpost 2025)

**What it is**  
A Chrome Extension that delivers a Technical Analysis snapshot (RSI, MACD, EMA50/200, Stoch, ATR), produces a signal (bias, confidence, stop/target), and uses Chrome **Built‑in AI** (on‑device: Prompt + Summarizer + Translator) to explain the rationale in plain English. Optional hybrid with a FastAPI backend for OHLCV, TA features and basic backtests.

## Demo and submission
- Live demo: <URL>
- Video (≤3 min): <URL>
- Devpost project: <URL>

## Why Built‑in AI
- On‑device reasoning for privacy and latency.
- Demonstrates **Prompt API** (structured JSON response), **Summarizer API** (TL;DR of current page), and **Translator API** (EN↔PT).

## How to test (judge‑friendly)
1) Install the extension build (link).
2) Open a real B3 ticker news page (e.g., VALE3).
3) Open the Side Panel → see TA snapshot and AI explanation.
4) Export note as JSON/CSV.
5) (Optional) Toggle EN/PT and run the backend endpoints via the hosted demo.

## Architecture (high‑level)
- **Client**: Chrome Extension (MV3, side panel) with on‑device Built‑in AI.
- **Server (optional)**: FastAPI for `/ohlcv`, `/ta/snapshot`, `/backtest/basic`, caching, metrics; optional `/rationale_audit` using Gemini Developer API / Firebase AI Logic for Best Hybrid eligibility.

## Disclaimers
This is an educational tool; not financial advice.

## License
MIT
