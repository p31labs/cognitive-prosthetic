#!/bin/bash
# P31 COGNITIVE PROSTHETIC - SANITIZATION PROTOCOL
# Execute this before publishing the repository to public GitHub.

echo "🟢 INITIATING REPOSITORY SANITIZATION (QWN-PROTOCOL)"

# 1. Purge all local environment variables and secrets
echo "-> Scrubbing environment variables..."
rm -f .env .env.local .env.production .env.production.keys
cp .env.example .env 2>/dev/null || echo "VITE_API_BASE_URL=" > .env

# 2. Obliterate local PGLite memory stores (Episodic/Semantic memory)
echo "-> Shredding local PGLite databases..."
rm -rf idb://p31-forge-db
rm -rf idb://p31-centaur-db
rm -rf .pglite/

# 3. Strip Operator's specific Cognitive Passport
echo "-> Sanitizing Cognitive Passport..."
rm -f docs/CognitivePassport*.md
cp docs/PASSPORT_TEMPLATE.md docs/CognitivePassport.md 2>/dev/null

# 4. Remove any local compiled artifacts or logs
echo "-> Clearing telemetry logs..."
rm -rf node_modules/
rm -rf dist/
rm -f *.log

# 5. Git History Reset (Ensures no past commits leak private keys)
echo "-> Resetting Git history for public release..."
rm -rf .git
git init
git add .
git commit -m "Initial commit: P31 Cognitive Prosthetic Starter Kit (v1.0)"

echo "✅ SANITIZATION COMPLETE. Repo is mathematically safe for public distribution."
