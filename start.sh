#!/bin/bash
set -e

export NGINX_PORT=${PORT:-3000}
RANDOM_STR=$(cat /proc/sys/kernel/random/uuid | cut -c1-8)
export WEB_PATH="/${RANDOM_STR}/"

cd /opt/myapp
./gateway setting -port 38421 -webBasePath "${WEB_PATH}" || true
./gateway setting -subPort 47512 || true
./gateway setting -listenIP 127.0.0.1 || true

envsubst '${NGINX_PORT} ${WEB_PATH}' < /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

./gateway &
sleep 3
nginx -t
exec nginx -g "daemon off;"
