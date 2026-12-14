# Debian's libc supports runtimes that deny pwritev2 (Alpine/musl 1.2.6 does not).
FROM nginx:1.31.11-trixie@sha256:cacb487b866d9ff19a3c0080eff3cd5279eb9fdf7cb87a8d7b2a48670c558d05

COPY nginx.conf.tpl /etc/nginx/templates/nginx.conf.tpl
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]
