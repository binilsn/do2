# Build stage
FROM node:26.3.0-alpine3.23 AS build

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build


# Production stage (Caddy)
FROM caddy:alpine

# Copy build output
COPY --from=build /app/dist /usr/share/caddy

# Caddy config
COPY config/Caddyfile /etc/caddy/Caddyfile

EXPOSE 80 443