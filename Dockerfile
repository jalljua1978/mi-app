# 1️⃣ Imagen base oficial de Node.js (ligera)
FROM node:18-alpine

# 2️⃣ Directorio de trabajo dentro del contenedor
WORKDIR /usr/src/app

# 3️⃣ Copiamos solo los archivos de dependencias
COPY package*.json ./

# 4️⃣ Instalamos dependencias (en modo producción)
RUN npm ci --omit=dev

# 5️⃣ Copiamos el resto del código al contenedor
COPY . .

# 6️⃣ Definimos la variable de entorno del puerto
ENV PORT=3000

# 7️⃣ Exponemos el puerto que usará la aplicación
EXPOSE 3000

# 8️⃣ Comando que se ejecutará al iniciar el contenedor
CMD ["npm", "start"]