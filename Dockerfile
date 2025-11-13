# Multi-stage build: build with Node, export static files, serve with nginx

FROM node:20-slim AS builder
WORKDIR /app

# Install dependencies required for build
COPY package*.json ./
RUN npm ci --silent

# Copy source and produce a static export
COPY . .
# Build the Next.js app; then export static files to `out/`
RUN npm run build && npx next export -o out

# Final image: nginx serves the exported static files
FROM nginx:1.25-alpine AS runner
COPY --from=builder /app/out /usr/share/nginx/html

# Copy local nginx config if present (will overwrite default)
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
