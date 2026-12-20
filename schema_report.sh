#!/bin/bash
DB="${1:-mydb.sqlite}"
OUT="schema_report.txt"

if [[ ! -f "$DB" ]]; then
  echo "Error: Database file '$DB' not found." >&2
  exit 1
fi

{
  echo "Schema report for $DB, generated $(date)"
  echo
  echo "Objects:"
  sqlite3 -noheader "$DB" "SELECT type || ': ' || name FROM sqlite_schema WHERE (type='table' AND name NOT LIKE 'sqlite_%') OR type='view' ORDER BY type, name;"

  while IFS=$'\t' read -r obj_type t; do
    [[ -z "$t" ]] && continue
    esc=${t//\"/\"\"}      # escape for double-quoted identifiers
    lit=${t//\'/\'\'}     # escape for single-quoted string literals

    echo
    echo "========================================"
    echo "== $t ($obj_type) =="
    echo "========================================"
    sqlite3 -header -column "$DB" "PRAGMA table_info(\"$esc\");"
    echo
    echo "Row count: $(sqlite3 "$DB" "SELECT COUNT(*) FROM \"$esc\";")"
    echo
    echo "CREATE statement:"
    sqlite3 "$DB" "SELECT sql || ';' FROM sqlite_schema WHERE type='$obj_type' AND name='$lit';"
  done < <(sqlite3 -noheader -separator $'\t' "$DB" "SELECT type, name FROM sqlite_schema WHERE (type='table' AND name NOT LIKE 'sqlite_%') OR type='view' ORDER BY type, name;")
} > "$OUT"

echo "Report written to $OUT"