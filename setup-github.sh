#!/bin/bash

cd "$(dirname "$0")"

echo ""
echo "📁 Werkmap: $(pwd)"
echo ""

if [ ! -f "index.html" ]; then
  echo "❌ index.html niet gevonden."
  exit 1
fi

rm -rf .git

git init
git add .
git commit -m "Initial commit — ArrivalAsia website"
git branch -M main
git remote add origin https://github.com/camarados-crypto/arrivalasia.git
git push -u origin main

echo ""
echo "✅ Klaar! Je website staat nu op GitHub."
echo "🚀 GitHub Actions deployt nu automatisch naar arrivalasia.com"
echo ""
