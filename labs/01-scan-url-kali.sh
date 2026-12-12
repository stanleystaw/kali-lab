#!/usr/bin/env bash
# Vidéo 2 (version détaillée) : premier scan d'une URL réelle.
# Site de formation déployé sur Render, appartenant au cours. Lecture seule.
# La cible est donnée par la variable TARGET (nom d'hôte, sans https://).
LESSON=01-scan-url-kali
. "$(dirname "$0")/lib.sh"
prepare_env
HOST="${TARGET:?TARGET doit être défini}"
U="https://$HOST"

note "Étape 1 : qui je suis et où je suis"
run "whoami"
run "pwd"

note "Étape 2 : mettre à jour la liste des logiciels"
run "sudo apt update"

note "Étape 3 : mettre à jour les logiciels installés"
run "sudo apt -y full-upgrade"

note "Étape 4 : installer nmap et curl"
run "sudo apt install -y nmap curl"

note "Étape 5 : vérifier que les deux outils sont installés"
run "nmap --version | head -n 1"
run "curl --version | head -n 1"

note "Étape 6 : découper une URL en morceaux"
run "echo \"$U/\" | cut -d / -f 1"
run "echo \"$U/\" | cut -d / -f 3"

note "Étape 7 : demander au site s'il répond"
run "curl -sI $U/"

note "Étape 8 : vérifier la porte HTTP (port 80)"
run "curl -sI http://$HOST/"

note "Étape 9 : interroger la page de contrôle du site"
run "curl -s $U/health"

note "Étape 10 : trouver l'adresse IP derrière le nom"
run "getent hosts $HOST"

note "Étape 11 : chercher les ports web ouverts"
run "sudo nmap -Pn -p 80,443 $HOST"

note "Étape 12 : identifier les services et leurs versions"
run "sudo nmap -Pn -sV -p 80,443 $HOST"

note "Étape 13 : relire l'en-tête du serveur"
run "curl -sI $U/ | grep -i '^server'"

note "Fin de la vidéo 2"
