FROM ghcr.io/romenkova/doska-web:0.31.1

ENV PORT=8888 \
    NGINX_ENTRYPOINT_LOCAL_RESOLVERS=1 \
    NGINX_ENVSUBST_FILTER="^(PORT|DOSKA_SERVER_URL|NGINX_LOCAL_RESOLVERS)$"

RUN rm /etc/nginx/conf.d/default.conf
COPY doska.conf.template /etc/nginx/templates/default.conf.template
