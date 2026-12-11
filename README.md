# Laboratoire Kali (GitHub Actions)

Chaque cours est un script dans `labs/`. Le workflow `kali-lab.yml` lance le script dans un conteneur `kalilinux/kali-rolling`, avec les vrais outils (nmap, curl), puis enregistre toute la sortie comme artefact.

## Lancer un cours
Onglet **Actions** → **Kali lab** → **Run workflow** → nom du script (par exemple `01-scan-url-kali`).

## Règle
Les cibles sont uniquement locales (127.0.0.1) ou des machines de test créées pour le cours. Ne jamais scanner un système tiers.

## Cours
- `00-bases-kali` : vidéo 1, les bases du terminal (ls, pwd, cd, mkdir, sudo…).
- `01-scan-url-kali` : vidéo 2, premier scan sur une URL. Cible par défaut : lab-boutique-formation.onrender.com.

Le laboratoire crée l'utilisateur `kali` (sudo sans mot de passe) dans l'image officielle kalilinux/kali-rolling, puis exécute chaque commande en tant que `kali`.
