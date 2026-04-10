FROM node:20-slim

WORKDIR /app

RUN groupadd -r appuser && useradd -r -g appuser appuser

COPY package*.json ./

RUN npm ci --production

COPY --chown=appuser:appuser . .

USER appuser

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD node -e "require('http').get('http://localhost:8080/health', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"

CMD ["npm", "start"]