# API Contracts (V1)

## GET /ohlcv
- Query: `ticker`, `range` (e.g. `6mo`), `interval` (`1d`), `adjust` (bool)
- Response:
```json
{
  "ticker": "VALE3",
  "timezone": "America/Sao_Paulo",
  "source": "yfinance|brapi",
  "candles": [{"t": "2025-06-01T00:00:00Z", "o": 0, "h": 0, "l": 0, "c": 0, "v": 0}],
  "meta": {"range": "6mo", "interval": "1d", "rows": 0}
}
```

## GET /ta/snapshot
- Response:
```json
{
  "ticker": "VALE3",
  "last": {"t": "2025-10-01T00:00:00Z", "price": 0},
  "rsi14": 0,
  "macd": {"line": 0, "signal": 0, "hist": 0},
  "ema": {"e50": 0, "e200": 0, "cross": "golden|death|null"},
  "stochastic": {"k": 0, "d": 0},
  "atr14": 0,
  "signal": {"bias": "bullish|bearish|neutral", "score": 0, "stop": 0, "target": 0},
  "meta": {"updated_at": "2025-10-01T00:00:00Z", "bars": 0}
}
```

## POST /backtest/basic
- Body:
```json
{
  "ticker": "VALE3",
  "strategy": "rsi_reversion|ema_crossover",
  "params": {},
  "range": "2y",
  "interval": "1d",
  "costs": {"fee_bps": 10, "slippage_bps": 10}
}
```
- Response:
```json
{
  "trades": 0, "win_rate": 0.0, "avg_ret": 0.0, "cum_ret": 0.0, "max_dd": 0.0,
  "equity_curve_sample": [{"t":"2025-01-01T00:00:00Z", "value": 100.0}],
  "notes": []
}
```

## POST /rationale_audit  (Hybrid)
- Body:
```json
{"note": "<free text>", "ta_snapshot": {...}, "locale": "en-US"}
```
- Response:
```json
{"ok": true, "notes": ["Checks passed"]}
```
