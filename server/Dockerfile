FROM ghcr.io/romenkova/doska-server:0.31.1

ENV HOST=:: PORT=8888 AUTH_LOGIN=admin ALWAYS_AUTH=true

COPY --chmod=755 server-entrypoint.sh /usr/local/bin/doska-server-entrypoint
ENTRYPOINT ["doska-server-entrypoint"]
CMD ["node", "--import", "tsx", "src/index.ts"]
