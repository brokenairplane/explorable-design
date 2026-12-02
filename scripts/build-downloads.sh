#!/usr/bin/env bash
# Build the two downloads attached to the `latest` release:
#   explorable-design.zip  the skill folder, in the shape claude.ai's skill upload expects
#   explorable-design.md   the whole skill as one text file, for any chat assistant
#
# Usage: scripts/build-downloads.sh [out-dir]   (default: dist)
# Needs bash, zip and unzip. Every check exits non-zero: a missing file never
# produces a smaller download quietly.
set -euo pipefail

NAME=explorable-design
REPO_URL=https://github.com/brokenairplane/explorable-design
ROOT=$(cd "$(dirname "$0")/.." && pwd)
SKILL_PARENT="$ROOT/skills"
SKILL_DIR="$SKILL_PARENT/$NAME"
OUT=${1:-dist}
mkdir -p "$OUT"
OUT=$(cd "$OUT" && pwd)
ZIP="$OUT/$NAME.zip"
MD="$OUT/$NAME.md"
SHA=${GITHUB_SHA:-$(git -C "$ROOT" rev-parse HEAD)}
BUILT=$(date -u +%Y-%m-%d)

die() { echo "build-downloads: $*" >&2; exit 1; }
warn() {
  if [ -n "${GITHUB_ACTIONS:-}" ]; then echo "::warning::$*"; else echo "warning: $*" >&2; fi
}

# Every file in the skill folder, relative to it, in a stable order.
list_sources() { (cd "$SKILL_DIR" && find . -type f | sed 's|^\./||' | LC_ALL=C sort); }

# The description as one line: the `description:` value plus its folded continuation lines.
front_matter_description() {
  awk 'NR==1{next} /^---$/{exit}
       /^description:/{on=1; sub(/^description:[ ]*(>-|>|\|)?[ ]*/, ""); d=$0; next}
       on && /^[^ ]/{on=0}
       on{sub(/^[ ]+/, ""); d=d (d==""?"":" ") $0}
       END{print d}' "$SKILL_DIR/SKILL.md"
}

check_skill() {
  [ -f "$SKILL_DIR/SKILL.md" ] || die "missing $SKILL_DIR/SKILL.md"
  [ "$(head -n1 "$SKILL_DIR/SKILL.md")" = "---" ] || die "SKILL.md does not open with YAML front matter"
  local name desc len
  name=$(awk 'NR>1 && /^---$/{exit} /^name:/{sub(/^name:[ ]*/, ""); print; exit}' "$SKILL_DIR/SKILL.md")
  [ "$name" = "$NAME" ] || die "front matter name '$name' does not match folder '$NAME'"
  desc=$(front_matter_description)
  len=${#desc}
  [ "$len" -gt 0 ] || die "front matter has no description"
  [ "$len" -le 1024 ] || die "description is $len characters; the Agent Skills limit is 1024"
  if [ "$len" -gt 200 ]; then
    warn "description is $len characters; support.claude.com's custom-skill article states a 200-character maximum for claude.ai uploads"
  fi
  [ "$(list_sources | grep -c '^references/')" -gt 0 ] || die "no reference files found"
}

build_zip() {
  rm -f "$ZIP"
  (cd "$SKILL_PARENT" && zip -q -r -X "$ZIP" "$NAME")
  local want got
  want=$(list_sources | sed "s|^|$NAME/|")
  got=$(unzip -Z1 "$ZIP" | grep -v '/$' | LC_ALL=C sort)
  [ "$want" = "$got" ] || die "zip contents differ from the skill folder:
$(diff <(echo "$want") <(echo "$got") || true)"
}

md_header() {
  cat <<EOF
# Explorable Design: the whole skill in one file

This is the explorable-design skill: instructions that teach an AI assistant to
design, build and review explorables, explanations where the reader changes a
simulation and watches what follows.

- Source: $REPO_URL
- Commit: $SHA
- Built: $BUILT (UTC)

How to use it: attach this file to a chat in ChatGPT, Gemini or any other
assistant (or paste it in), say "Follow the skill in this file", then ask for
what you want explained. For Claude, upload $NAME.zip as a skill instead.

The skill below points at files such as \`references/principles.md\`. Every one
of those files is included further down this document, under a heading naming
its path, so "read references/x.md" means "read that section below".

EOF
}

# One source file, fenced by begin/end markers so check_md can cut it back out.
md_section() {
  local rel=$1
  printf '\n---\n\n# File: %s\n\n<!-- begin %s -->\n' "$rel" "$rel"
  cat "$SKILL_DIR/$rel"
  [ -z "$(tail -c1 "$SKILL_DIR/$rel")" ] || printf '\n'
  printf '<!-- end %s -->\n' "$rel"
}

build_md() {
  local rel
  {
    md_header
    md_section SKILL.md
    while IFS= read -r rel; do
      [ "$rel" = SKILL.md ] || md_section "$rel"
    done < <(list_sources)
  } > "$MD"
}

# Cut every section back out of the single file and compare it with its source.
check_md() {
  local rel sum=0 size
  while IFS= read -r rel; do
    cmp -s <(awk -v b="<!-- begin $rel -->" -v e="<!-- end $rel -->" \
               '$0==e{on=0} on{print} $0==b{on=1}' "$MD") \
           <(sed -e '$a\' "$SKILL_DIR/$rel") \
      || die "$rel is missing from or altered in $MD"
    sum=$((sum + $(wc -c < "$SKILL_DIR/$rel")))
  done < <(list_sources)
  [ "$(grep -c '^<!-- begin ' "$MD")" -eq "$(list_sources | wc -l)" ] \
    || die "$MD has a different number of sections than the skill folder has files"
  size=$(wc -c < "$MD")
  [ "$size" -gt "$sum" ] || die "$MD is $size bytes, smaller than its $sum bytes of sources"
  echo "$NAME.md: $size bytes from $sum bytes of sources in $(list_sources | wc -l | tr -d ' ') files"
}

check_skill
build_zip
echo "$NAME.zip: $(unzip -Z1 "$ZIP" | grep -vc '/$') files under $NAME/"
build_md
check_md
