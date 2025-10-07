# Usa una imagen base de Node.js (version 16)
FROM node:16-alpine

# Crea el directorio de trabajo en el contenedor
WORKDIR /usr/src/app

# Copia el package.json y package-lock.json (si existe)
COPY package*.json ./

# Instala las dependencias del proyecto
RUN npm install

# Copia todos los archivos del proyecto al contenedor
COPY . .

# Exponer el puerto en el que la aplicación escuchará (generalmente 3000 para Node.js)
EXPOSE 3000

# Comando para iniciar la aplicación
CMD ["npm", "start"]
