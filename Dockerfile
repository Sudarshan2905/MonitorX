
FROM node:22-alpine

WORKDIR /app

# Copy dependency files first for better caching
COPY package*.json ./

# Install production dependencies
RUN npm ci --omit=dev

# Copy application source
COPY --chown=node:node . .

# Run as non-root user
USER node

EXPOSE 8000

CMD ["npm", "start"]
