
#!/usr/bin/env bash
set -euo pipefail

# Define gzip filter for this repo
git config filter.gz.clean "gzip -c --best"
git config filter.gz.smudge "gzip -d"
git config filter.gz.required true

echo "Clean/smudge filter 'gz' installed."

Content="# Define filters applied to large file
dist/releases/apex/f100/f100.sql filter=gz
src/database/halo/apex_apps/f100/f100.sql filter=gz"
echo "$Content" > .gitattributes

echo "Updated .gitattributes."

echo "Remember to update .gitignore as needed."