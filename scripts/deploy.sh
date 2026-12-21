#!/usr/bin/env bash
# Builds the site and publishes it to https://shah-aayush.github.io
# (the gh-pages branch of the Shah-Aayush.github.io repo). Needs push access to that repo.
set -euo pipefail
cd "$(dirname "$0")/.."
TARGET="${DEPLOY_REPO:-https://github.com/Shah-Aayush/Shah-Aayush.github.io.git}"
[ -z "$(git status --porcelain)" ] || { echo "Commit your changes first, so the live site always matches a commit."; exit 1; }
SHA="$(git rev-parse --short HEAD)"
npm run build
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
git clone -q --depth 1 --branch gh-pages "$TARGET" "$WORK/site"
rsync -a --delete --exclude .git dist/ "$WORK/site/"
touch "$WORK/site/.nojekyll"
cd "$WORK/site"
git add -A
if git diff --cached --quiet; then echo "Already up to date."; exit 0; fi
git commit -qm "Deploy $SHA"
git push -q origin gh-pages
echo "Published $SHA. Live in about a minute."
