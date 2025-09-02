# 1. Llamamos la imagen base de nuestro proyecto con el python 3.1 y su versión más ligera
FROM python:3.9-slim

# 2. Definimos directorio de trabajo dentro del contenedor
WORKDIR /app

# 2.5 spark para funcionar necesita java
RUN apt-get update && apt-get install -y openjdk-21-jre

# 3. Copiamos el archivo de requqerimientos e instalamos dependencias
COPY requirements.txt .
RUN pip install -r requirements.txt


# 4. Copiamos todos los archivos 
COPY . .


#5. El comando para ejeuctar la app
CMD ["python","app.py"]