
# Use the unprivileged Nginx image to run the gateway as a non-root user.
FROM nginxinc/nginx-unprivileged:1.27-alpine

# Copy the gateway template; the image entrypoint expands environment variables.
COPY templates /etc/nginx/templates

# Define the upstream services and Docker DNS resolver.
ENV DNS_RESOLVER=127.0.0.11 \
    WEB_UPSTREAM=web:8080 \
    LINKS_UPSTREAM=links:8000 \
    REDIRECT_UPSTREAM=redirect:8000 \
    ANALYTICS_UPSTREAM=analytics:8000

# Document the unprivileged Nginx listening port.
EXPOSE 8080
