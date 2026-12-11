#!/usr/bin/env bash
# Cours 1 : reconnaissance de base sur une cible de test.
# La cible est la machine elle-même (127.0.0.1) : on ne scanne jamais de système tiers.
set -euo pipefail

echo "== 1. Démarrage d'une cible de test locale (serveur web sur le port 8080) =="
python3 -m http.server 8080 --bind 127.0.0.1 > /tmp/target.log 2>&1 &
TARGET_PID=$!
trap 'kill $TARGET_PID 2>/dev/null || true' EXIT
sleep 2

echo
echo "== 2. Ports ouverts et services (nmap -sV) =="
nmap -sV -p 22,80,8080 127.0.0.1

echo
echo "== 3. En-têtes HTTP renvoyés par le service trouvé =="
curl -sI http://127.0.0.1:8080 | head -5

echo
echo "== Fin du cours 1 =="
