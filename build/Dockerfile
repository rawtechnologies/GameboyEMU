FROM nginx:alpine
COPY . /usr/share/nginx/html
# Custom configuration to handle $PORT env variable typically required by Cloud Run
RUN echo 'server { listen ${PORT:-8080}; location / { root /usr/share/nginx/html; index index.html; } }' > /etc/nginx/conf.d/default.conf.template
CMD sh -c "envsubst '\$PORT' < /etc/nginx/conf.d/default.conf.template > /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"
