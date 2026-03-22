#!/usr/bin/env bash
# =============================================================================
# setup.sh
# Run once after cloning a repo into Projects/.
# Previously installed the Obsidian sync hook — no longer needed since sync
# is handled by obsidian-headless (ob sync --continuous) as a systemd service.
# =============================================================================

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Repo ready: $(basename "$REPO_DIR")"
echo "Obsidian sync is handled automatically by the obsidian-sync systemd service."
echo "No post-commit hook needed."
