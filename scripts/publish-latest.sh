#!/usr/bin/env bash
# Attach the built downloads to the release tagged `latest`, so
#   https://github.com/brokenairplane/explorable-design/releases/latest/download/<file>
# always serves the newest build.
#
# The release is edited in place, never deleted and recreated: deleting it would
# 404 both download URLs until the new one exists. The `latest` tag is moved to
# the commit that was built, and the release is re-marked as GitHub's latest on
# every run, so a version release published by hand cannot keep the URLs.
#
# Usage: scripts/publish-latest.sh [out-dir]   (default: dist)
# Needs gh authenticated (GH_TOKEN) with contents: write, and git push access.
set -euo pipefail

TAG=latest
OUT=${1:-dist}
SHA=${GITHUB_SHA:-$(git rev-parse HEAD)}
FILES=("$OUT/explorable-design.zip" "$OUT/explorable-design.md")
for f in "${FILES[@]}"; do
  [ -s "$f" ] || { echo "publish-latest: $f is missing or empty" >&2; exit 1; }
done

NOTES="Newest build of the explorable-design skill, from commit $SHA ($(date -u +%Y-%m-%d)).

- explorable-design.zip: upload to Claude (Customize > Skills).
- explorable-design.md: the whole skill in one file for ChatGPT, Gemini or any chat.

Rebuilt on every push to main. The \`latest\` tag moves with it; for a fixed version, install the plugin at that version instead."

git push --force origin "$SHA:refs/tags/$TAG"

if gh release view "$TAG" >/dev/null 2>&1; then
  gh release upload "$TAG" "${FILES[@]}" --clobber
  gh release edit "$TAG" --title "Latest build" --notes "$NOTES" \
    --draft=false --prerelease=false --latest
else
  gh release create "$TAG" "${FILES[@]}" --verify-tag --title "Latest build" \
    --notes "$NOTES" --latest
fi

resolved=$(gh api "repos/{owner}/{repo}/releases/latest" --jq .tag_name)
[ "$resolved" = "$TAG" ] || {
  echo "publish-latest: releases/latest resolves to '$resolved', not '$TAG'" >&2
  exit 1
}
echo "releases/latest -> $TAG at $SHA"
