#!/usr/bin/env bash
# Vidéo 1 : les bases du terminal Kali. Toutes les commandes sont réelles.
LESSON=00-bases-kali
. "$(dirname "$0")/lib.sh"
prepare_env

note "Étape 1 : vérifier le système"
run "head -2 /etc/os-release"
run "whoami"

note "Étape 2 : mettre à jour la liste des paquets"
run "sudo apt update"

note "Étape 3 : où suis-je ?"
run "pwd"

note "Étape 4 : créer un dossier et un fichier"
run "mkdir cours"
run "cd cours && pwd"
run "echo 'Premier fichier de test' > notes.txt"
run "ls -l"
run "cat notes.txt"

note "Étape 5 : voir aussi les fichiers cachés"
run "ls -la"

note "Étape 6 : remonter d'un dossier"
run "cd .."
run "pwd"
run "ls"

note "Étape 7 : copier, déplacer, supprimer"
run "cp cours/notes.txt copie.txt"
run "mv copie.txt cours/copie-deplacee.txt"
run "ls cours"
run "rm cours/copie-deplacee.txt"

note "Étape 8 : installer un outil avec apt"
run "sudo apt install -y tree"
run "mkdir -p projets/labo/2026 && tree projets"

note "Étape 9 : nettoyer"
run "rm -r projets"
run "ls"

note "Étape 10 : les droits administrateur avec sudo"
run "sudo whoami"
run "echo \$HOME"

note "Fin de la vidéo 1"
