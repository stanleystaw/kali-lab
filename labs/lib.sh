# Bibliothèque commune des cours. Chaque commande est exécutée pour de vrai, par l'utilisateur
# "kali" (sudo sans mot de passe, comme sur une installation Kali standard).
# Pour chaque étape, on enregistre la commande, le dossier, la sortie et le code de retour.
set -u
export DEBIAN_FRONTEND=noninteractive
LESSON="${LESSON:?LESSON doit être défini}"
OUT="/lab/logs/$LESSON"
mkdir -p "$OUT"
i=0
CWD=/home/kali
KALI_ENV="env HOME=/home/kali USER=kali LOGNAME=kali PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

# Préparation de l'environnement (non filmée) : sudo, utilisateur kali, certificats.
prepare_env() {
  apt-get update -qq > /dev/null
  apt-get install -y -qq sudo ca-certificates > /dev/null
  if ! id kali >/dev/null 2>&1; then
    useradd -m -s /bin/bash kali
  fi
  echo "kali ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/kali
  chmod 440 /etc/sudoers.d/kali
}

short() {  # chemin affiché dans l'invite : ~ pour le dossier personnel
  case "$1" in
    /home/kali) echo "~" ;;
    /home/kali/*) echo "~${1#/home/kali}" ;;
    *) echo "$1" ;;
  esac
}

note() {   # titre d'étape, affiché comme commentaire dans la vidéo
  i=$((i+1)); printf '%s\n' "$1" > "$OUT/$(printf %02d $i).note"
  echo; echo "# $1"
}

run() {    # commande réelle, exécutée en tant que kali, dans le dossier courant
  i=$((i+1)); id=$(printf %02d $i)
  printf '%s\n' "$1" > "$OUT/$id.cmd"
  printf '%s\n' "$CWD" > "$OUT/$id.cwd"
  echo; echo "kali@kali:$(short "$CWD")\$ $1"
  local script="cd '$CWD' && { $1 ; }; code=\$?; printf '\n__CWD__:%s\n' \"\$(pwd)\"; exit \$code"
  runuser -u kali -- $KALI_ENV bash -c "$script" > "$OUT/$id.raw" 2>&1
  code=$?
  local new
  new=$(grep '^__CWD__:' "$OUT/$id.raw" | tail -1 | cut -d: -f2-)
  [ -n "$new" ] && CWD="$new"
  grep -v '^__CWD__:' "$OUT/$id.raw" > "$OUT/$id.out"
  printf '%s\n' "$code" > "$OUT/$id.code"
  cat "$OUT/$id.out"
  echo "[code de retour : $code]"
}
