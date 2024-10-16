# Usar una imagen base de Python ligera
FROM python:3.11-slim

# Crear y establecer el directorio de trabajo
WORKDIR /app

# Copiar el archivo de dependencias y la aplicación
COPY requirements.txt requirements.txt
COPY app/ app/
COPY templates/ templates/

# Actualizar el sistema, instalar pip y las dependencias
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3-pip \
    && pip install --no-cache-dir -r requirements.txt \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Exponer el puerto que usará la aplicación Flask
EXPOSE 5000

# Definir el comando de inicio
CMD ["python", "app/main.py"]
