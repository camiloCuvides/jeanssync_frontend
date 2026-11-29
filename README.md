# JeansSync · Frontend

Tienda JeansSync (HTML, CSS y JavaScript sin compilación), servida con Nginx.
La API en PHP está en el repo `jeanssync_backend`.

## Despliegue
1. Despliega este repo (usa el `Dockerfile`).
2. Define la variable de entorno `API_URL` con la URL pública del backend,
   por ejemplo `https://jeanssync-backend.kyracloud.com/`.
   Al arrancar, el contenedor escribe esa URL en `assets/js/config.js`.
   Si el panel no permite variables de entorno, pon la URL directamente en `assets/js/config.js`.
3. En el backend, `APP_URL` debe ser la URL de este frontend (para CORS y el correo de recuperación).

## En local
Abre la carpeta con cualquier servidor estático y pon en `assets/js/config.js` la URL del backend
(por ejemplo `http://localhost/jeanssync_backend/`). Recuerda agregar ese origen en `CORS_ORIGENES` del backend.
