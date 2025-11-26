#!/bin/sh
set -e

echo "[entrypoint] Using S3_ORIGIN=${S3_ORIGIN}"

mkdir -p /var/cache/nginx

envsubst '${S3_ORIGIN}' < /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

echo "[entrypoint] Generated nginx.conf:"
cat /etc/nginx/nginx.conf

nginx -g "daemon off;"