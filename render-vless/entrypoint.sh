#!/bin/sh
set -e
PORT="${PORT:-10000}"
: "${VLESS_UUID:?VLESS_UUID is required}"
: "${ANYTLS_SERVER:?ANYTLS_SERVER is required}"
: "${ANYTLS_PORT:?ANYTLS_PORT is required}"
: "${ANYTLS_PASSWORD:?ANYTLS_PASSWORD is required}"
: "${ANYTLS_SNI:?ANYTLS_SNI is required}"
mkdir -p /etc/sing-box
sed -e "s|__PORT__|${PORT}|g" \
    -e "s|__VLESS_UUID__|${VLESS_UUID}|g" \
    -e "s|__ANYTLS_SERVER__|${ANYTLS_SERVER}|g" \
    -e "s|__ANYTLS_PORT__|${ANYTLS_PORT}|g" \
    -e "s|__ANYTLS_PASSWORD__|${ANYTLS_PASSWORD}|g" \
    -e "s|__ANYTLS_SNI__|${ANYTLS_SNI}|g" \
    /etc/sing-box/config.json.template > /etc/sing-box/config.json
exec /usr/local/bin/sing-box run -c /etc/sing-box/config.json
