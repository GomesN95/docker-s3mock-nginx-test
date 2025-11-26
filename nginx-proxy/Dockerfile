FROM nginx:1.27

RUN apt-get update && apt-get install -y gettext-base curl

RUN mkdir -p /var/cache/nginx && chmod -R 777 /var/cache/nginx

COPY nginx.conf.template /etc/nginx/nginx.conf.template
COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

EXPOSE 80

CMD ["/entrypoint.sh"]