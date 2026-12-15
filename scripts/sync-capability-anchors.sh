#!/usr/bin/env bash
# The IG publisher numbers CapabilityStatement anchors by position (#<Type>1-<n>),
# so rewrite every page link to match the resource order in the current file.
set -euo pipefail

cs=input/vocabulary/CapabilityStatement-DHPCapabilityStatement.json
script=$(mktemp)
trap 'rm -f "$script"' EXIT

jq -r '.rest[0].resource | to_entries[]
  | "s/DHPCapabilityStatement\\.html#\(.value.type)1-[0-9]+\\b/DHPCapabilityStatement.html#\(.value.type)1-\(.key + 1)/g"' \
  "$cs" > "$script"

grep -rlE 'DHPCapabilityStatement\.html#' input/pagecontent input/translations --include='*.md' \
  | xargs -r sed -E -i -f "$script"
