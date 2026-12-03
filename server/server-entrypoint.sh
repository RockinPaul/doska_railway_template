#!/bin/sh
set -eu

: "${BASE_URL:?doska requires BASE_URL for sign-in and MCP discovery}"
: "${DATABASE_URL:?doska requires DATABASE_URL for persistent boards}"
: "${AUTH_PASSWORD:?doska requires AUTH_PASSWORD to seed the administrator}"
: "${AUTH_SECRET:?doska requires AUTH_SECRET to sign sessions}"

exec docker-entrypoint.sh "$@"
