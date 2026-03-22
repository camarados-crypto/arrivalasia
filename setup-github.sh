#!/bin/bash

cd "$(dirname "$0")"

echo ""
echo "📁 Werkmap: $(pwd)"
echo ""

if [ ! -f "index.html" ]; then
  echo "❌ index.html niet gevonden."
  exit 1
fi

git add .
git commit -m "Update ArrivalAsia website"
git push

echo ""
echo "✅ Klaar! Wijzigingen staan live op arrivalasia.com"
echo ""
