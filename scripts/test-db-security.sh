#!/usr/bin/env bash
set -euo pipefail
app=$(cd "$(dirname "$0")/.." && pwd)
if [[ ! -x "$app/supabase/scripts/test-db-security.sh" ]]; then
  echo 'Clone Luca404/trackrs-supabase as ../supabase beside trackr first.' >&2
  exit 1
fi
if [[ -n ${2:-} ]]; then set -- "$1" "$(realpath "$2")"; fi
cd "$app/supabase"
exec scripts/test-db-security.sh "$@"
