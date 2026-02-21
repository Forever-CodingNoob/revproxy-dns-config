#!/usr/bin/env sh
# VIBE CODING WARNING
set -eu

cd /srv/services/reverse-proxy

# Renew ONLY the No-IP/webroot cert
docker compose run --rm certbot renew --cert-name forvkusa.ddns.net --quiet

# Renew ONLY the BIND/RFC2136 wildcard cert
docker compose run --rm certbot-dns renew --cert-name forvkusa.csie.org --quiet

# Reload nginx so it picks up renewed files
docker compose exec -T webserver nginx -s reload
