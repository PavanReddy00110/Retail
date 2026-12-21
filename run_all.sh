#!/usr/bin/env bash
# Linux/Mac: MYSQL_PASSWORD=yourpass ./run_all.sh
set -e; cd "$(dirname "$0")/scripts"
export MYSQL_USER=${MYSQL_USER:-root} MYSQL_PASSWORD=${MYSQL_PASSWORD:-root}
for s in 00_generate_data 01_profile 02_clean 03_load_dwh 04_run_sql 05_validate 06_dashboard 07_diagrams; do echo "== $s"; python3 $s.py; done
