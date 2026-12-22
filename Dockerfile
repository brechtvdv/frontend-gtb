FROM node:24-alpine AS bouw
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
RUN npm run build

FROM caddy:2-alpine
COPY --from=bouw /app/dist /srv
COPY Caddyfile /etc/caddy/Caddyfile
