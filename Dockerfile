# =========================================================
# JeansSync · FRONTEND (HTML/CSS/JS servidos con Nginx)
# Variable de entorno: API_URL = URL pública del backend
#   ej: https://jeanssync-backend.kyracloud.com/
# =========================================================
FROM nginx:alpine

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY docker/40-api-url.sh /docker-entrypoint.d/40-api-url.sh
RUN chmod +x /docker-entrypoint.d/40-api-url.sh

COPY index.html /usr/share/nginx/html/
COPY paginas /usr/share/nginx/html/paginas
COPY assets /usr/share/nginx/html/assets

EXPOSE 80
