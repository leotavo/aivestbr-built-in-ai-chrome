# ADR 0001 — Built‑in AI APIs on‑device

## Decision
Use Chrome Built‑in AI: **Prompt**, **Summarizer**, **Translator** on‑device.

## Status
Accepted (2025‑10‑04).

## Rationale
- Low latency, privacy, and a clear demonstration of the challenge's core tech.
- Structured output via Prompt → JSON schema improves reliability.

## Consequences
- Client includes feature detection and graceful fallbacks.
