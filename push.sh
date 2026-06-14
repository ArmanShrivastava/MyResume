#!/bin/bash
# Run this from your Terminal to push the portfolio to GitHub
# cd to the folder containing this file first, then:  bash push.sh

set -e

FOLDER="$(cd "$(dirname "$0")" && pwd)"
cd "$FOLDER"

echo "→ Cleaning up stale git locks..."
find .git -name "*.lock" -delete 2>/dev/null || true

echo "→ Renaming branch to main..."
git branch -M main

echo "→ Pushing to https://github.com/ArmanShrivastava/MyResume.git ..."
git push -u origin main

echo ""
echo "✓ Done! Your portfolio is live."
echo "  Enable GitHub Pages: repo → Settings → Pages → Source: main / (root)"
echo "  Live URL: https://ArmanShrivastava.github.io/MyResume"
