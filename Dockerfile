FROM caddy:2-alpine@sha256:003a97808e781aa9f7e75cc2f43d34d461099031faf5e20faefb9f61126836f0

COPY Caddyfile /etc/caddy/Caddyfile
COPY _site /usr/share/caddy/

# Caddy writes its own state into these even with no TLS to manage, so they have
# to belong to the user that ends up running it.
RUN chown -R 65534:65534 /data /config

# nobody, by number, so the host can resolve it without the image's passwd file.
USER 65534:65534

# Unprivileged, so above 1024. The reverse proxy in front of this is told which
# port to use by a label in its own deployment config rather than guessing.
EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD ["wget", "-q", "-O", "/dev/null", "http://localhost:8080/"]
