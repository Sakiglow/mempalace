#!/bin/bash
# SessionStart hook — installs project dependencies so tests and linters
# work in Claude Code on the web sessions. Runs only in remote (web) sessions.
set -euo pipefail

# Only run in Claude Code on the web; local sessions manage their own env.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Sync the virtualenv with dev dependencies (pytest, ruff, etc.).
# uv is pre-installed in cloud sessions. Idempotent: safe to re-run.
uv sync --extra dev
