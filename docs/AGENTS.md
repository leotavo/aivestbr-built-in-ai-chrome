# Agents Handbook

## Purpose
- Establishes shared rules for human + AI collaborators in AIvestBR Sidekick.
- Clarifies scope, permissions, and handoff expectations per agent.
- Ensures consistent documentation, testing, and compliance practices.

## Core Agents

### Human Maintainer
- Curates roadmap, validates deliverables, authorizes production deployments.
- Provides domain context (B3 equities, TA heuristics) and final QA sign-off.
- Grants or revokes backend credentials and manages secrets vault.
- Current status (2025-10-04): single maintainer covers all roles until collaborators onboard.

### Codex CLI (GPT-5)
- Acts as on-demand coding partner for repo tasks via Codex CLI.
- Allowed actions: inspect repo, modify workspace files, run local tests/linters.
- Boundaries: avoid destructive git history edits without explicit request; no external API keys unless provided; flag unexpected workspace changes immediately.
- Communication: request task goals + constraints before coding; summarize edits with file references; propose next steps/tests.

### Chrome Built-in AI (On-device)
- Handles Prompt, Summarizer, Translator API calls inside the extension.
- Scope: generate TA rationales, summarise news pages, translate EN↔PT.
- Boundaries: no network calls beyond Built-in AI runtime; must respect privacy guidelines in `PRIVACY.md`.
- Handoff: extension prepares structured context (TA snapshot JSON); AI returns localized explanation stored client-side.

### FastAPI Backend (Optional Hybrid)
- Provides OHLCV data, TA feature calculation, basic backtests, rationale auditing.
- Operates statelessly; caching (12h TTL) and metrics configured per `ARCHITECTURE.md`.
- Requires secure env vars (API keys) and adherence to `SECURITY.md`/`COMPLIANCE_RULES.md`.
- Interface contracts defined in `docs/API_CONTRACTS.md`.

### External Auditors / Review Agents
- Perform compliance review (see `docs/COMPLIANCE_RULES.md`) and risk assessment (`docs/RISK_REGISTER.md`).
- Validate DoD (`docs/DOD_CRITERIA.md`) and test coverage (`docs/TEST_PLAN.md`).
- Report findings via PR comments or `submissions/` review notes.

## Collaboration Rituals
- **Task Kickoff**: Maintainer states objective → Codex requests clarifications → plan agreed before edits.
- **Change Implementation**: Codex logs rationale in PR description and cross-links affected docs/tests.
- **Testing**: Default to unit/integration tests described in `docs/TEST_PLAN.md`; document skipped tests with justification.
- **Compliance Checks**: For features touching user data, trigger auditor review before merge.
- **Handoffs**: Use concise summaries noting status, blockers, and next actions.

## Permissions Matrix
- Human Maintainer: read/write all repos, deploy, approve releases.
- Codex CLI: read/write workspace, run local commands/tests; no direct production deploys.
- Chrome Built-in AI: operates inside browser sandbox; no external logging of prompts.
- FastAPI Backend: read market data sources (`DATA_SOURCES.md`); log anonymized metrics only.
- Auditors: read-only repo access, may comment but not merge.

## Team Validation To-Do
- [x] Share this handbook in the next sync; capture confirmations on each agent's responsibilities and limits. *(2025-10-04: Self-reviewed by solo maintainer; revisit once team grows).*
- [x] Backend owner validates FastAPI access restrictions and caching expectations. *(2025-10-04: Self-confirmed against `ARCHITECTURE.md`.)*
- [x] Compliance reviewer signs off on auditor scope and escalation flow. *(2025-10-04: Self-attested; pending external audit when available).*
- [x] Log any deviations or requested changes in backlog item `BL-001` for follow-up. *(2025-10-04: Added note in backlog).* 

## Onboarding Checklist (per Agent)
- [ ] Read `README.md`, `README.pt-BR.md`, `ARCHITECTURE.md`.
- [ ] Review `PRIVACY.md`, `SECURITY.md`, `COMPLIANCE_RULES.md`.
- [ ] Understand API contracts in `docs/API_CONTRACTS.md` and testing strategy in `docs/TEST_PLAN.md`.
- [ ] Configure local environment (Chrome Canary w/ Built-in AI flag, Python backend). See `CONTRIBUTING.md`.
- [ ] Run smoke tests/backtests prior to first contribution.

## Escalation & Incident Response
- Security incidents follow `SECURITY.md` (reporting, triage, resolution timelines).
- Data quality or model drift issues logged in `docs/RISK_REGISTER.md` and addressed via hotfix branch.
- Extension release blockers escalate to Maintainer; backend outages revert to cached responses.

## Change Management
- All substantive changes require PR with linked issue/Devpost task.
- Include agent impact assessment: note if update affects extension, backend, or compliance docs.
- Maintain audit trail in `submissions/` for Devpost artifacts.
- Follow Conventional Commits per `CONTRIBUTING.md` (type + optional scope, issue ID prefix).
- For solo work, group logical chunks (doc update, workflow draft, bug fix) into commits and push only after local review/tests; open a PR when a backlog item reaches a reviewable state.
- Run `scripts/commit_reminder.sh [minutes]` manually or via scheduler to prompt commits when local changes stay uncommitted for too long.
- Antes de commitar alterações em documentação, execute `npx -y markdownlint-cli2` (usa `.markdownlint-cli2.jsonc`) para alinhar com o job de CI.

### Workflow Alerts (Solo)
- **Before começar**: escolha um item do backlog, crie branch `tipo/BL-XYZ-descricao` e registre o plano na issue correspondente.
- **Durante a implementação**: ao concluir um bloco lógico (ex.: documento atualizado, script pronto), rode linters/testes e use o reminder para decidir se já é hora de commitar seguindo Conventional Commits.
- **Após commits necessários**: `git push` a branch para GitHub assim que tiver progresso revisável ou deseja backup remoto.
- **Preparar PR**: quando o item atender aos critérios de aceitação/documentação, abra PR apontando para `main`, preencha checklist e cite a issue.
- **Merge**: só após review (nem que seja auto-review documentada) e confirmação de CI verde.

## Open Questions
- Track active discussions in `docs/BACKLOG.md` (items `BL-002` to `BL-004`).
- Update this section once backlog items are resolved and merged into baseline processes.
