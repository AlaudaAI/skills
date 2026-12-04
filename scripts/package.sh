#!/bin/sh
# Packages every skill as dist/<name>.zip, the form the Gemini app and Gemini in Chrome take as an upload: SKILL.md at
# the root, references beside it, no scripts. Also writes dist/SHA256SUMS.txt, and a release must carry it: with exactly
# one asset on a release, `gemini extensions install` takes that asset for the extension itself, and a skill zip has no
# gemini-extension.json. With two, it installs this repository's source.
set -eu
cd "$(dirname "$0")/.."
rm -rf dist && mkdir dist
for dir in skills/*/; do
  name=$(basename "$dir")
  [ "$(sed -n 's/^name: //p' "$dir/SKILL.md" | head -1)" = "$name" ] || { echo "$name: the name in SKILL.md is not the folder's" >&2; exit 1; }
  (cd "$dir" && zip -qrX "../../dist/$name.zip" SKILL.md $([ -d references ] && echo references) -x '*/.*')
done
cd dist && { command -v sha256sum >/dev/null && sha256sum ./*.zip || shasum -a 256 ./*.zip; } | sed 's# \./# #' > SHA256SUMS.txt
cat SHA256SUMS.txt
