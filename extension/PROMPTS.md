# Prompts & JSON Schema (on‑device)

## Prompt — TA Explanation → JSON
**JSON Schema**
```json
{
  "type":"object",
  "properties":{
    "bias":{"enum":["bullish","bearish","neutral"]},
    "conviction":{"type":"integer","minimum":0,"maximum":100},
    "rationale":{"type":"array","items":{"type":"string"}},
    "risks":{"type":"array","items":{"type":"string"}},
    "stop":{"type":"number"},
    "target":{"type":"number"}
  },
  "required":["bias","conviction","rationale","stop","target"]
}
```

**System**: You are concise. Interpret technical indicators and return **valid JSON** only. No promises.

**User (template)**
```
Facts: {rsi14, macd:{line,signal,hist}, ema:{e50,e200,cross}, stochastic:{k,d}, atr14, lastPrice}
Rules: stop = lastPrice - 1.5*ATR14; target ≈ stop + 1.3*(lastPrice - stop)
Return JSON matching the schema.
```

## Summarizer — TL;DR of page
- type: key‑points, length: medium, format: markdown
- context: "Company news / earnings / market update"

## Translator — EN↔PT
- Translate short trade notes accurately; keep numbers and tickers unchanged.
