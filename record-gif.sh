#!/usr/bin/env bash
set -e

# ---------------------------------------------------------
# disco-grep GIF recorder
# crisp terminal capture using asciinema + agg
# ---------------------------------------------------------

if ! command -v asciinema >/dev/null; then
  echo "Install asciinema first:"
  echo "  brew install asciinema   OR   pip install asciinema"
  exit 1
fi

if ! command -v agg >/dev/null; then
  echo "Install agg first (asciinema gif renderer):"
  echo "  brew install agg"
  echo "  OR https://github.com/asciinema/agg"
  exit 1
fi

OUT="${1:-disco.gif}"
shift || true

TMP_CAST="$(mktemp -t disco.cast.XXXXXX)"

echo
echo "🕺 Recording disco-grep session..."
echo "Press Ctrl+C when you're happy with the footage."
echo

# record
asciinema rec \
  --quiet \
  --title "disco-grep" \
  -c "./disco-grep $*" \
  "$TMP_CAST"

echo
echo "✨ Rendering GIF..."

agg \
  --font-size 18 \
  --speed 1.0 \
  --theme dracula \
  "$TMP_CAST" \
  "$OUT"

rm "$TMP_CAST"

echo
echo "✅ Done → $OUT"
