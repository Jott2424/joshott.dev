#!/bin/sh
# Upload the site to the server. Run from anywhere: ./deploy.sh
set -e
cd "$(dirname "$0")"
rsync -avz --delete \
  --exclude .DS_Store \
  --exclude template.html \
  htdocs/ josh@joshott.dev:/var/www/htdocs/
echo "Deployed: https://joshott.dev"
