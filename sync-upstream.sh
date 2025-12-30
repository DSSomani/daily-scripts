#!/usr/bin/env bash
set -e

# CONFIG (edit these)
MY_BRANCH="dev-dharmik-latest"
UPSTREAM_BRANCH="origin/dev-manish"

echo "🔍 Checking for uncommitted changes..."
if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "❌ Working tree is dirty. Commit or stash first."
  exit 1
fi

echo "🔁 Fetching latest from origin..."
git fetch origin

echo "🔀 Switching to $MY_BRANCH..."
git checkout $MY_BRANCH

echo "🔄 Merging $UPSTREAM_BRANCH into $MY_BRANCH..."
git merge --no-edit $UPSTREAM_BRANCH

echo "✅ Sync complete."
echo "You may now push your updated branch with:"
echo "   git push origin $MY_BRANCH"