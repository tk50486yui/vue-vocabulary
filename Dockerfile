FROM nginx:alpine3.18

WORKDIR /usr/share/nginx/html

COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf
COPY --chmod=755 nginx/40-runtime-config.sh /docker-entrypoint.d/40-runtime-config.sh

RUN apk update && \
    apk add --no-cache nodejs npm

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]