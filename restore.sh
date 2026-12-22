#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
file=All-Stories-Videos-Subtitles-Pictures.zip
sha=b73cf458c51c53f90ba858ba3562c1ed4ec3d25d21d94103ff6000456aab1363
if [[ -e "$file" ]]; then
  echo "$sha  $file" | sha256sum -c -
  exit
fi
tmp=$(mktemp ./stories.XXXXXXXX)
trap 'rm -- "$tmp"' EXIT
cat stories.{000..128} > "$tmp"
echo "$sha  $tmp" | sha256sum -c -
unzip -tq "$tmp"
mv -- "$tmp" "$file"
trap - EXIT
echo "Ready: $file"
