#!/usr/bin/env bash
# Ручная подстановка адресов, если вы публикуете без GitHub Actions.
# Manual URL fill-in if you publish without GitHub Actions.
# Usage: ./tools/set-urls.sh YOUR_GITHUB_USERNAME foldrawer
set -euo pipefail
USER_NAME="${1:?GitHub username}"; REPO="${2:-foldrawer}"
SITE="https://$(echo "$USER_NAME" | tr '[:upper:]' '[:lower:]').github.io/${REPO}/"
REPOURL="https://github.com/${USER_NAME}/${REPO}"
sed -i.bak "s|__SITE_URL__|${SITE}|g; s|__REPO_URL__|${REPOURL}|g" index.html robots.txt sitemap.xml
rm -f index.html.bak robots.txt.bak sitemap.xml.bak
echo "Done: ${SITE}"
