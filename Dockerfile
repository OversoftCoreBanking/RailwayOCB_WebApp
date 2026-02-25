FROM nginx:alpine

RUN rm /etc/nginx/conf.d/default.conf

# Copiamos template
COPY nginx.conf.template /etc/nginx/conf.d/default.conf.template

# Copiamos el build de Vite
COPY dist /usr/share/nginx/html

CMD ["sh", "-c", "envsubst '$PORT' < /etc/nginx/conf.d/default.conf.template > /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]