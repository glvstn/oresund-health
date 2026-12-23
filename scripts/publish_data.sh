#!/usr/bin/env bash
# Publicerar datafilerna i grenen "data" på GitHub, där Vercel läser dem (se vercel.json).
# Vinden (data/vind.json) bakas in i current.json som fältet "vind".
# Grenen har alltid bara en commit, den skrivs över varje gång så att repot inte växer.
# En fil som saknas i denna körning behåller sin förra version. Används av .github/workflows/refresh.yml.
set -euo pipefail
cd "$(dirname "$0")/.."

BRANCH=data
FILES="klorofyll.json klarhet.json prognos.json"
tmp=$(mktemp -d)
export GIT_INDEX_FILE="$tmp/index"   # eget index, arbetskopian rörs inte

python3 - "$tmp/current.json" <<'PY'
import json, pathlib, sys
current = json.loads(pathlib.Path("data/current.json").read_text(encoding="utf-8"))
wind = pathlib.Path("data/vind.json")
if wind.exists():
    current["vind"] = json.loads(wind.read_text(encoding="utf-8"))
else:
    print("Ingen vind i denna körning")
pathlib.Path(sys.argv[1]).write_text(json.dumps(current, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
PY

# Utgå från det som redan är publicerat. Kod 2 betyder att grenen inte finns än, allt annat är ett riktigt fel.
code=0
git ls-remote --exit-code --heads origin "$BRANCH" >/dev/null || code=$?
if [ "$code" -eq 0 ]; then
  git fetch --quiet --depth=1 origin "$BRANCH"
  git read-tree FETCH_HEAD
elif [ "$code" -ne 2 ]; then
  echo "Kunde inte läsa grenen $BRANCH" >&2; exit "$code"
fi

add() { git update-index --add --cacheinfo "100644,$(git hash-object -w "$2"),$1"; echo "Publicerar $1"; }

add current.json "$tmp/current.json"
for f in $FILES; do
  [ -f "data/$f" ] || { echo "Behåller förra versionen av $f"; continue; }
  python3 -m json.tool "data/$f" >/dev/null   # avbryt hellre än att publicera trasig JSON
  add "$f" "data/$f"
done
# Säger åt Vercel att inte bygga en förhandsversion varje gång grenen uppdateras.
printf '{ "git": { "deploymentEnabled": false } }\n' > "$tmp/vercel.json"
add vercel.json "$tmp/vercel.json"

commit=$(git -c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com" \
  commit-tree "$(git write-tree)" -m "Data $(date -u +'%Y-%m-%d %H:%M') UTC")
git push --quiet --force origin "$commit:refs/heads/$BRANCH"
echo "Klart"
