
FROM nginx:1.27-alpine

COPY templates /etc/nginx/templates

ENV DNS_RESOLVER=127.0.0.11 \
    WEB_UPSTREAM=web:80 \
    LINKS_UPSTREAM=links:8000 \
    REDIRECT_UPSTREAM=redirect:8000 \
    ANALYTICS_UPSTREAM=analytics:8000
