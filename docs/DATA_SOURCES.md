# Data Sources

- **yfinance** — primary source (adjusted, split/dividend aware)
- **brapi** — fallback when yfinance throttles or misses a symbol
- Timezone normalization to America/Sao_Paulo; cache TTL 12h; headers `Vary: Origin`
