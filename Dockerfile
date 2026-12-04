FROM node:20-alpine

WORKDIR /app

# Copiar archivos de dependencias e instalarlas
COPY package*.json ./
RUN npm ci

# Copiar el código fuente, configuración de TypeScript y tests
COPY . .

# Compilar TypeScript (si existe script build en package.json)
RUN npm run build --if-present

# Comando por defecto al iniciar el contenedor
CMD ["npm", "start"]