FROM node:20-alpine
WORKDIR /app

# Copiar solo lo necesario para el servidor
COPY package*.json ./
RUN npm ci --omit=dev

COPY server/ ./server/

EXPOSE 3001
ENV NODE_ENV=production

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -q -O- http://localhost:3001/health || exit 1

CMD ["node", "server/index.js"]
