# homebrew-unsigned-tap

Homebrew tap restoring macOS casks disabled by Homebrew (`fails_gatekeeper_check`) and removing Gatekeeper quarantine on install.

- Run `mise run gate` before every push (`hk.pkl` enforces this on `pre-push`).
- Keep this single root `AGENTS.md`; never add `CLAUDE.md`, `GEMINI.md`, `.cursorrules`, `.windsurfrules`, or `.clinerules`.
- Standards baseline: `thedavidweng/home` (`docs/standards.md`).
- Do not edit cask `version`/`sha256` stanzas manually; `autobump.yml` and `sync.yml` manage bumps and upstream imports.
- Quarantine removal (`xattr -d com.apple.quarantine`) is the only intentional deviation from `Homebrew/homebrew-cask`.
- Maintenance scripts live in `scripts/` and unit/compatibility tests in `tests/`.
- Skills (reference only; install project-level via `npx skills add <pkg> -a codex`): `mattpocock/skills` (engineering/review), `emilkowalski/skills` (design/UI/motion), `thedavidweng/skills` (maintenance).
