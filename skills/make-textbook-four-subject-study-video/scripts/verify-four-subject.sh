#!/bin/zsh

set -euo pipefail

PROJECT="${TEXTBOOK_FOUR_SUBJECT_PROJECT:-/Users/ryanpeng/Documents/短视频相关/knowledge-paper-template}"

if [[ $# -ne 1 || "$1" == "--help" || "$1" == "-h" ]]; then
  echo "Usage: verify-four-subject.sh <slug>"
  [[ $# -eq 1 ]] && exit 0
  exit 1
fi

SLUG="$1"
cd "$PROJECT"
node scripts/validate-content.mjs "$SLUG"
npm run curriculum:template:validate
npm run curriculum:voice:validate -- "$SLUG"
npm run curriculum:release:validate -- "$SLUG"
echo "Four-subject release verified and ready for publishing: $SLUG"
