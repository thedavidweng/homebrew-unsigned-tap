# Cleanup lessons

Notes from automated Daily cleanup runs. Append new findings; do not duplicate.

## 2026-12-03

- **Committed bytecode cache.** `scripts/__pycache__/sync_disabled_casks.cpython-314.pyc` was swept into a large squash commit (#712). Compiled bytecode is machine/interpreter-specific build output, bloats history, and goes stale silently. Fixed by untracking it and adding `__pycache__/` and `*.py[cod]` to `.gitignore`. Watch for: running `python3 scripts/...` or the test suite locally before a broad `git add -A`.
- **Unused import.** `scripts/check_cask_health.py` imported `os` without using it. Removed. Watch for: leftovers after refactoring scripts onto `pathlib`.
- **Validation baseline.** `python3 -m unittest discover -s tests` has 23 failures/errors on a Linux box without Homebrew/Ruby (autobump, radar, platform and compatibility tests shell out to `brew`). Compare the failing set before and after a change instead of expecting a green run off macOS.
