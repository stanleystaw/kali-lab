# Laboratoire Kali (GitHub Actions)

Chaque cours est un script dans `labs/`. Le workflow `kali-lab.yml` lance le script dans un conteneur `kalilinux/kali-rolling`, avec les vrais outils (nmap, curl), puis enregistre toute la sortie comme artefact.

## Lancer un cours
Onglet **Actions** → **Kali lab** → **Run workflow** → nom du script (par exemple `01-initiation-kali`).

## Règle
Les cibles sont uniquement locales (127.0.0.1) ou des machines de test créées pour le cours. Ne jamais scanner un système tiers.
