# Extension Blueprint (MV3 — docs only)

**Manifest (MV3)**
- `manifest_version: 3`
- `permissions`: `activeTab`, `storage`, `sidePanel`
- `host_permissions`: `<all_urls>` (minimize if possible)
- `action.default_title`: "AIvestBR"
- `side_panel.default_path`: `panel.html`
- (If using Origin Trial features like Proofreader) document token/flag

**Built‑in AI (client)**
- **Prompt**: TA facts → structured JSON + bullets
- **Summarizer**: TL;DR of current page (toggle)
- **Translator**: EN↔PT for trade note

**UI (Side Panel)**
- Header: Ticker + Period + EN/PT toggle
- Cards: Snapshot TA → Signal/Stop/Target → Explanation → TL;DR → Export
- States: loading, error, offline; accessible microcopy
