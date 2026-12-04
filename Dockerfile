# Build stage
FROM node:24-alpine AS build
WORKDIR /src

# Install exact dependency versions from the lockfile
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund

# Copy project files and build the Nuxt application
COPY . .
RUN npm run build

# Runtime stage
FROM node:24-alpine AS runtime
WORKDIR /app

ENV HOST=0.0.0.0 \
    PORT=3000 \
    NODE_ENV=production

# Only the self-contained Nitro output is needed at runtime
COPY --from=build --chown=node:node /src/.output ./.output

# Run as the unprivileged node user, not root
USER node
EXPOSE 3000

CMD ["node", ".output/server/index.mjs"]
