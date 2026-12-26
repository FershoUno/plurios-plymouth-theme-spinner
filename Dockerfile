FROM ubuntu:24.04

# Entorno de compilación para el paquete Debian de plurios-plymouth-theme-spinner.
# Herramienta requerida: dpkg-deb (paquete dpkg). Las utilidades base (bash, coreutils,
# sed, awk, findutils) ya están presentes en la imagen base.
# No se instalan dependencias de ejecución declaradas en DEBIAN/control.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        dpkg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work
