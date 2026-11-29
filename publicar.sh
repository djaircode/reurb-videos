#!/usr/bin/env bash
# Publica esta pasta no GitHub Pages como repositório público "reurb-videos".
# Pré-requisito: gh auth login (uma vez neste computador).
set -euo pipefail
cd "$(dirname "$0")"
REPO=${REPO:-reurb-videos}
USER=$(gh api user --jq .login)
[ -d .git ] || { git init -q -b main; git add index.html videos capas; git commit -qm "Vídeos da REURB: Novela das Frutas Cap. 1 e série 60 s (Dias 1–5)"; }
gh repo view "$USER/$REPO" >/dev/null 2>&1 || gh repo create "$REPO" --public --source . --remote origin --description "Vídeos curtos sobre REURB e QGIS (Benjamin Constant, AM)"
git push -u origin main
gh api -X POST "repos/$USER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 || true
echo "Endereço (pode levar alguns minutos para entrar no ar): https://$USER.github.io/$REPO/"
