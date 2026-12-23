#!/bin/sh
# robot.sh — robot quotidien GitHub : pousse les commits du jour selon calendar-futur.txt
# Exécuté par .github/workflows/pixel-art.yml (schedule 11h00 UTC + workflow_dispatch manuel).
# Les commits sont signés de l'email noreply de J3ff3z : ils comptent sur SON profil
# même lorsque c'est le bot GitHub Actions qui pousse (GitHub attribute par email auteur).
#
# Variables :
#   DRY_RUN=1             simulation : aucun commit, aucun push (le garde-fou est quand même lu)
#   FAKE_DATE=AAAA-MM-JJ  force la date du jour (tests)
set -u

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CALENDAR="$SCRIPT_DIR/calendar-futur.txt"
TODAY=${FAKE_DATE:-$(date -u +%F)}

COUNT=$(grep -E "^$TODAY " "$CALENDAR" | awk '{print $2}')
COUNT=${COUNT:-0}
echo "== robot pixel-art == date UTC : $TODAY | commits prevus : $COUNT"

if [ "$COUNT" -eq 0 ]; then
  echo "Rien a pousser aujourd'hui."
  exit 0
fi

git config user.name "J3ff3z"
git config user.email "166908150+J3ff3z@users.noreply.github.com"

# Garde-fou d'idempotence : ne pousser que les commits manquants du jour
if [ "${DRY_RUN:-0}" != "1" ]; then
  git fetch origin main
  git reset --hard origin/main
fi
EXISTING=$(git log origin/main --grep="pixel-art $TODAY" --format=%H | wc -l | tr -d ' ')
REMAINING=$((COUNT - EXISTING))
echo "Deja presents sur origin/main : $EXISTING | restants : $REMAINING"
if [ "$REMAINING" -le 0 ]; then
  echo "Jour deja complet, rien a faire."
  exit 0
fi

if [ "${DRY_RUN:-0}" = "1" ]; then
  i=$((EXISTING + 1))
  while [ "$i" -le "$COUNT" ]; do
    echo "DRY_RUN : commit vide + push #$i/$COUNT (message : pixel-art $TODAY $i/$COUNT)"
    i=$((i + 1))
  done
  echo "DRY_RUN termine : $REMAINING pushs simules, rien n'a ete pousse."
  exit 0
fi

i=$((EXISTING + 1))
FAILED=0
while [ "$i" -le "$COUNT" ]; do
  git commit --allow-empty -m "pixel-art $TODAY $i/$COUNT"
  if ! git push origin HEAD:main; then
    echo "ECHEC du push #$i/$COUNT" >&2
    FAILED=1
  else
    echo "push #$i/$COUNT effectue"
  fi
  i=$((i + 1))
  if [ "$i" -le "$COUNT" ]; then sleep 1; fi
done

if [ "$FAILED" -eq 0 ]; then
  echo "Termine : $COUNT commits pousses pour le $TODAY."
else
  echo "Termine avec des erreurs - un prochain run completera les manquants." >&2
fi
exit $FAILED
