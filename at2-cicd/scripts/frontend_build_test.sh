#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$ROOT_DIR/angular/hello-angular"

if [ ! -d "$APP_DIR" ]; then
  echo "Projet Angular introuvable: $APP_DIR"
  echo "Veuillez le générer (voir at2-cicd/angular/README.md)"
  exit 1
fi

echo "[1/3] Install"
(cd "$APP_DIR" && npm ci)

echo "[2/3] Test"
(cd "$APP_DIR" && npm test -- --watch=false)

echo "[3/3] Build"
(cd "$APP_DIR" && npm run build)
