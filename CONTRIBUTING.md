# Contributing (Docs‑only phase)

This repository currently contains **documentation and blueprints only**.  
Please use issues/PRs to improve clarity, testability and Devpost compliance.

## How to contribute
- Open an issue with clear title and context.
- For PRs, update the relevant docs and check the submission checklist.
- Keep the scope focused: no source code in this phase.
- Validate CI workflows locally by running `act pull_request` and `act push` whenever `.github/workflows/` changes.

## Style
- English first (Devpost requirement). PT‑BR section is optional.
- Short sections, judge‑friendly steps, and explicit links.
- Run `npx -y markdownlint-cli2` before pushing docs changes so local results match CI.

## Commit Policy
- Follow [Conventional Commits](https://www.conventionalcommits.org/) (`type(scope?): subject`).
- Supported types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `ci`, `perf`.
- Prefix subject with issue ID when applicable (e.g., `feat BL-002: ...`). Keep subject ≤72 characters.
- Body must explain rationale and testing for non-trivial changes.
- Optional template available at `.gitmessage`; set via `git config commit.template .gitmessage`.
- `scripts/commit_reminder.sh` can be run (manual, cron, or `watch`) to warn about pending commits.
