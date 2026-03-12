#!/bin/bash
# AI-Fröna Deployment Script

cd "$(dirname "$0")"

# Add and push changes
git add ,
git commit -m "Update: $(date)" || echo "Inga ändringar att committa"
git push

# Trigger deployment via API
echo "Påbörjar GitHub Pages deployment..."
gh api -X POST "repos/grasberg/ai-frona/pages/deployments" \
  -F ref="master" \
  -F environment="github-pages"

echo "Klart! Följ deployment här: https://github.com/grasberg/ai-frona/pages"
