FROM lscr.io/linuxserver/wireguard:latest

RUN apk add --no-cache nginx bash

COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh \
 && mkdir -p /run/nginx

ENTRYPOINT ["/entrypoint.sh"]
