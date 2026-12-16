#!/usr/bin/env bash
set -euo pipefail
app=$(cd "$(dirname "$0")/.." && pwd)
if [[ ! -x "$app/supabase/scripts/test-db-concurrency.sh" ]]; then
  echo 'Clone Luca404/trackrs-supabase as ../supabase beside trackr first.' >&2
  exit 1
fi
cd "$app/supabase"
exec scripts/test-db-concurrency.sh "$@"
