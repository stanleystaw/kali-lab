#!/usr/bin/env bash
# Cours 1 : initiation à Kali. Chaque commande est exécutée pour de vrai.
# Pour chaque étape, on enregistre la commande, sa sortie et son code de retour dans logs/course01/.
set -u
export DEBIAN_FRONTEND=noninteractive
OUT=/lab/logs/course01
mkdir -p "$OUT"
i=0

note() {                       # simple commentaire affiché dans la vidéo
  i=$((i+1)); printf '%s\n' "$1" > "$OUT/$(printf %02d $i).note"
  echo; echo "# $1"
}

run() {                        # commande réelle : tapée, exécutée, sortie enregistrée
  i=$((i+1)); id=$(printf %02d $i)
  printf '%s\n' "$1" > "$OUT/$id.cmd"
  echo; echo "\$ $1"
  bash -c "$1" > "$OUT/$id.out" 2>&1; code=$?
  printf '%s\n' "$code" > "$OUT/$id.code"
  cat "$OUT/$id.out"
  echo "[code de retour : $code]"
}

bg() {                         # service de test lancé en arrière-plan, détaché du shell
  i=$((i+1)); id=$(printf %02d $i)
  printf '%s\n' "$1" > "$OUT/$id.cmd"
  echo; echo "\$ $1 &"
  setsid bash -c "$1" > "$OUT/$id.service.log" 2>&1 < /dev/null &
  echo "[lancé en arrière-plan]"
}

note "Étape 1 : mise à jour de Kali"
run "apt update"
run "apt -y full-upgrade"

note "Étape 2 : installer nmap, curl et python3"
run "apt install -y nmap curl python3"

note "Étape 3 : lancer deux services de test sur cette machine"
bg "python3 -m http.server 8080 --bind 127.0.0.1"
bg "python3 /lab/labs/target-ftp.py"
sleep 3
run "curl -s -o /dev/null -w 'HTTP %{http_code}\n' http://127.0.0.1:8080/"

note "Étape 4 : trouver les ports ouverts"
run "nmap -p- --open 127.0.0.1"

note "Étape 5 : identifier les services et leurs versions"
run "nmap -sV -p 2121,8080 127.0.0.1"

note "Étape 6 : lire l'en-tête HTTP du serveur web"
run "curl -sI http://127.0.0.1:8080"

note "Fin du cours 1"
