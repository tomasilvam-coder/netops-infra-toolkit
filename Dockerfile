FROM node:20-alpine

WORKDIR /app

# Copiar manifiestos de dependencias e instalarlas
COPY package*.json ./
RUN npm ci

# Copiar el resto del código fuente, configuración TS y pruebas
COPY . .

# Compilar TypeScript (si existe script build en package.json)
RUN npm run build --if-present

# Comando por defecto al iniciar el contenedor
CMD ["npm", "start"]
