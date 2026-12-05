#!/bin/sh
set -eu
: "${MYSQLHOST:?MYSQLHOST is required}"
: "${MYSQLPORT:=3306}"
: "${MYSQLUSER:=root}"
: "${MYSQLPASSWORD:?MYSQLPASSWORD is required}"
export MYSQL_PWD="$MYSQLPASSWORD"
for i in $(seq 1 60); do
 if mysql --protocol=TCP -h "$MYSQLHOST" -P "$MYSQLPORT" -u "$MYSQLUSER" -e 'SELECT 1' >/dev/null 2>&1; then break; fi
 if [ "$i" -eq 60 ]; then echo 'Database connection failed' >&2; exit 1; fi
 sleep 2
done
for name in 01_Basic 02_Intermediate 03_Advanced 04_Professional; do
 mysql --default-character-set=utf8mb4 --protocol=TCP -h "$MYSQLHOST" -P "$MYSQLPORT" -u "$MYSQLUSER" < "/var/www/html/$name/database.sql"
done
unset MYSQL_PWD
exec apache2-foreground
