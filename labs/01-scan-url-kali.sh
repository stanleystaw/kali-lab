#!/usr/bin/env bash
# Vidéo 2 : premier scan sur une URL réelle (site déployé sur Render, appartenant au cours).
# La cible est donnée par la variable TARGET (nom d'hôte, sans https://).
LESSON=01-scan-url-kali
. "$(dirname "$0")/lib.sh"
prepare_env
HOST="${TARGET:?TARGET doit être défini}"

note "Étape 1 : mise à jour de Kali"
run "sudo apt update"
run "sudo apt -y full-upgrade"

note "Étape 2 : installer nmap et curl"
run "sudo apt install -y nmap curl"

note "Étape 3 : vérifier que le site répond"
run "curl -sI https://$HOST/"

note "Étape 4 : trouver l'adresse IP derrière l'URL"
run "getent hosts $HOST"

note "Étape 5 : trouver les ports web ouverts"
run "sudo nmap -Pn -p 80,443 $HOST"

note "Étape 6 : identifier les services et leurs versions"
run "sudo nmap -Pn -sV -p 80,443 $HOST"

note "Étape 7 : lire l'en-tête HTTP du site"
run "curl -sI https://$HOST/"

note "Fin de la vidéo 2"
