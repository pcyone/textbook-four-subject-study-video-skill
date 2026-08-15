#!/bin/zsh

set -euo pipefail

PROJECT="${TEXTBOOK_FOUR_SUBJECT_PROJECT:-/Users/ryanpeng/Documents/短视频相关/knowledge-paper-template}"

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: release-four-subject.sh <slug> [--dry-run]" >&2
  exit 1
fi
if [[ "$1" == "--help" || "$1" == "-h" ]]; then
  echo "Usage: release-four-subject.sh <slug> [--dry-run]"
  exit 0
fi

SLUG="$1"
DRY_RUN="${2:-}"
if [[ -n "$DRY_RUN" && "$DRY_RUN" != "--dry-run" ]]; then
  echo "Unknown option: $DRY_RUN" >&2
  exit 1
fi
if [[ ! -f "$PROJECT/content/curriculum/template-v1.json" ]]; then
  echo "Missing four-subject template contract: $PROJECT/content/curriculum/template-v1.json" >&2
  exit 1
fi

STEPS=(
  "node scripts/validate-content.mjs $SLUG"
  "npm run curriculum:template:validate"
  "npm run typecheck"
  "npm run voice:doubao -- $SLUG"
  "npm run curriculum:voice:validate -- $SLUG"
  "npm run render:all -- $SLUG"
  "npm run export:all -- $SLUG"
  "npm run qa:technical -- $SLUG"
  "npm run curriculum:qa:summary -- $SLUG"
)

cd "$PROJECT"

if [[ "$DRY_RUN" == "--dry-run" ]]; then
  echo "Project: $PROJECT"
  echo "Four-subject episode: $SLUG"
  printf '%s\n' "${STEPS[@]}"
  echo "Running read-only preflight validation..."
  node scripts/validate-content.mjs "$SLUG"
  npm run curriculum:template:validate
  npm run typecheck
  echo "Dry-run preflight passed. Source approval and manual six-sheet review remain required."
  exit 0
fi

node scripts/validate-content.mjs "$SLUG"
npm run curriculum:template:validate
npm run typecheck
npm run voice:doubao -- "$SLUG"
npm run curriculum:voice:validate -- "$SLUG"
npm run render:all -- "$SLUG"
npm run export:all -- "$SLUG"
npm run qa:technical -- "$SLUG"
npm run curriculum:qa:summary -- "$SLUG"

echo "Technical production finished for $SLUG."
echo "Inspect contact, visual-layout, lower-layout, all-cues, transitions, and summary-layout sheets."
echo "Then set approved/ready-for-publish, record SHA-bound layout approval, and run verify-four-subject.sh."
