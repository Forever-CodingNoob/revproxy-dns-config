# get tls cert for forvkusa.ddns.net
docker compose run --rm certbot certonly \
  --webroot -w /certbot/ \
  --cert-name forvkusa.ddns.net \
  --agree-tos -d forvkusa.ddns.net

# issue tls cert for *.forvkusa.csie.org and forvkusa.csie.org
docker compose run --rm certbot-dns certonly \
  --cert-name forvkusa.csie.org \
  --dns-rfc2136 --dns-rfc2136-credentials /rfc2136.ini \
  --dns-rfc2136-propagation-seconds 120 \
  --agree-tos \
  -d forvkusa.csie.org -d "*.forvkusa.csie.org"
# renew tls cert for *.forvkusa.csie.org and forvkusa.csie.org
docker compose run --rm certbot-dns renew


###############################################################################################################
# manually get tls certificate
docker compose run --rm certbot certonly --preferred-challenges dns --manual -d forvkusa.ddns.net -d forvkusa.csie.org -d \*.forvkusa.csie.org

# rebuild docker images
docker compose build

# restart specific docker compose container only
docker compose restart <service_name>
# or
docker compose up -d --no-deps <service_name>

# build image and restart specific docker compose container only
docker compose up -d --no-deps --build <service_name>

# reload nginx service in a running nginx container
docker exec -it <nginx_container_name> service nginx reload

# go into a container
docker exec -it <container_name> /bin/bash
