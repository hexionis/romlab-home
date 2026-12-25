# syntax=docker/dockerfile:1
# Builds the site with the published typeset image and serves it with Caddy.
FROM ghcr.io/hexionis/typeset:1 AS typeset

FROM typeset AS site
ARG TYPESET_BASE_URL
COPY . /site
RUN typeset build --root /site --out /dist --env production \
    && if [ -f /dist/_redirects.caddy ]; then \
         mv /dist/_redirects.caddy /redirects.caddy; \
       else \
         : > /redirects.caddy; \
       fi

FROM caddy:2.11-alpine
COPY --from=typeset /usr/share/typeset/Caddyfile /etc/caddy/Caddyfile
COPY --from=site /redirects.caddy /etc/caddy/redirects.caddy
COPY --from=site /dist /srv
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s \
    CMD wget -q --spider http://127.0.0.1/ || exit 1
