FROM node:20-alpine AS frontend-builder
WORKDIR /app/client
COPY client/package*.json ./
RUN npm install
COPY client/ ./
RUN npm run build

FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install --ignore-scripts
COPY server.js menu.json settings.json restaurant.db ./
COPY --from=frontend-builder /app/client/dist ./client/dist
EXPOSE 5000
CMD ["node", "server.js"]
