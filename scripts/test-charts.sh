#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
version=$(cat VERSION)
digest=sha256:$(printf '%064d' 1)
helm lint --strict charts/*

for chart in charts/*; do
  name=${chart##*/}
  case "$name" in
    aggregator|dispatcher) project=tools; tag=0.1.0 ;;
    *) project=services; tag=0.3.0 ;;
  esac
  helm package "$chart" --destination "$work" >/dev/null
  archive="$work/$name-$version.tgz"
  tar -xOf "$archive" "$name/LICENSE" | cmp - LICENSE
  helm template smoke "$archive" > "$work/rendered.yaml"
  grep -Fq "image: \"localhost/foresight-next-ai-$project/$name:$tag\"" "$work/rendered.yaml"
  if [[ $project == services ]]; then
    [[ $(grep -c 'path: /health' "$work/rendered.yaml") -eq 3 ]]
  fi
  helm template smoke "$archive" --set-string image.tag=custom > "$work/custom.yaml"
  grep -Fq "/$name:custom\"" "$work/custom.yaml"
  helm template smoke "$archive" --set image.repository=example.org/team/image \
    --set-string image.digest="$digest" --set-string image.tag=ignored > "$work/pinned.yaml"
  grep -Fq "image: \"example.org/team/image@$digest\"" "$work/pinned.yaml"
  if helm template smoke "$archive" --set image.digest=invalid >/dev/null 2>&1; then
    echo "$name accepted an invalid digest" >&2
    exit 1
  fi
  echo "$name passed"
done

for appliance in dishwasher fridge-freezer kettle microwave tv washing-machine; do
  helm template smoke charts/nilm --set appliance="$appliance" --set household=9 >/dev/null
done
if helm template smoke charts/nilm --set household=6 >/dev/null 2>&1; then
  echo "NILM accepted an unknown household" >&2
  exit 1
fi
