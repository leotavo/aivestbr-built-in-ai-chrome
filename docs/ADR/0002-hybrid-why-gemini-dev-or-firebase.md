# ADR 0002 — Why a Hybrid endpoint (Gemini Dev API / Firebase AI Logic)

## Decision
Expose `/rationale_audit` on the server using **Gemini Developer API** or **Firebase AI Logic**.

## Status
Proposed (2025‑10‑04).

## Rationale
- Satisfy the **Best Hybrid** award criteria.
- Offload compliance checks, caching and rate‑limited tasks to the server.

## Consequences
- Add one small server dependency and API key management (documented in RUNBOOK).
