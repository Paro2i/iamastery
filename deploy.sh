#!/bin/bash
set -e

PROJECT_DIR="$(pwd)"
REPO_URL="https://github.com/your-username/iamastery.git"

if [ ! -d ".git" ]; then
  git init
fi

git add .
if git diff --cached --quiet; then
  echo "Aucun changement à valider."
else
  git commit -m "Préparation du déploiement"
fi

git branch -M main

if git remote | grep -q origin; then
  echo "Remote origin déjà configuré."
else
  echo "Ajout du remote origin : $REPO_URL"
  git remote add origin "$REPO_URL"
fi

echo "Poussée vers GitHub sur la branche main..."
git push -u origin main

echo "Déploiement terminé. Vérifie GitHub Pages dans les paramètres du dépôt."