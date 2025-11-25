# Imagen base
FROM python:3.11-slim

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar los archivos al contenedor
COPY . /app

# Instalar dependencias y crear carpeta en una sola capa
RUN pip install --no-cache-dir -r requirements.txt && \
    mkdir -p /root/Recetas

# Comando por defecto al ejecutar el contenedor
CMD ["python", "main.py"]
