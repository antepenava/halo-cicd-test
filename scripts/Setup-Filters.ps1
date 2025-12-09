# Define gzip filter for this repo
git config filter.gz.clean "gzip -c --best"
git config filter.gz.smudge "gzip -d"
git config filter.gz.required true

Write-Host "Clean/smudge filter 'gz' installed."

$Content = "# Define filters applied to large file
dist/releases/apex/f100/f100.sql filter=gz
src/database/halo/apex_apps/f100/f100.sql filter=gz"
Set-Content -Path ".gitattributes" -Value $Content -Encoding UTF8 

Write-Host "Update .gitattributes."

Write-Host "Remember to update .gitignore as needed."