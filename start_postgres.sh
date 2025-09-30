#!/bin/bash

# Nombre del contenedor
CONTAINER_NAME=postgres-m3

# Si ya existe un contenedor con ese nombre, lo eliminamos
docker rm -f $CONTAINER_NAME 2>/dev/null

# Levantar el contenedor
docker run --name $CONTAINER_NAME \
  -e POSTGRES_PASSWORD=123 \
  -e POSTGRES_USER=hector \
  -e POSTGRES_DB=baseDatos \
  -p 5432:5432 \
  -d postgres

echo "🚀 Contenedor $CONTAINER_NAME iniciado con usuario 'hector' y base 'baseDatos'"
