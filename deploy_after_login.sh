#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ ! -f ".firebaserc" ]; then
  cp .firebaserc.example .firebaserc
  echo "Created .firebaserc. Edit it and replace YOUR_FIREBASE_PROJECT_ID first."
  exit 1
fi

npx --yes firebase-tools deploy --only hosting
