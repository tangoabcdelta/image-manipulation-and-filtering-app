# Multi-stage build for Next.js (uses slim Node images)
FROM node:20-slim AS builder

WORKDIR /app

# Install dependencies (including dev deps needed for build)
COPY package*.json ./
RUN npm ci

# Copy source and build
COPY . .
RUN npm run build

# Production image
FROM node:20-slim AS runner
ENV NODE_ENV=production
WORKDIR /app

# Copy over built assets and production node_modules from builder
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public
COPY --from=builder /app/package*.json ./
COPY --from=builder /app/node_modules ./node_modules

# If you have custom next config files, copy them too (no-op if missing)
COPY --from=builder /app/next.config.mjs ./  
COPY --from=builder /app/next.config.js ./  

EXPOSE 3000

CMD ["npm","start"]
