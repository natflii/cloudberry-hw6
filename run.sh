#!/usr/bin/env bash
set -euo pipefail

DB_HOST="team-05-nn"
DB_NAME="idp"
DB_USER="team22"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ ! -f /srv/gpfdist/team22/taxi_small.csv ]]; then
  echo "Не найден /srv/gpfdist/team22/taxi_small.csv"
  echo "Сначала выполните:"
  echo "mkdir -p /srv/gpfdist/team22"
  echo "cp /srv/gpfdist/taxi_small.csv /srv/gpfdist/team22/taxi_small.csv"
  exit 1
fi

psql -v ON_ERROR_STOP=1 -h "$DB_HOST" -U "$DB_USER" -d "$DB_NAME" \
  -f "$ROOT_DIR/sql/01_load.sql"

psql -v ON_ERROR_STOP=1 -h "$DB_HOST" -U "$DB_USER" -d "$DB_NAME" \
  -f "$ROOT_DIR/sql/02_analysis.sql"

echo "SQL-скрипты выполнены."
echo "После проверки выполните sql/03_cleanup.sql и scripts/cleanup_csv.sh."
