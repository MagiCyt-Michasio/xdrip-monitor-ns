FROM node:22-bookworm-slim
WORKDIR /app

COPY package.json ./
RUN npm install --omit=dev --no-audit --no-fund     && npm cache clean --force

COPY server.js ./
COPY public ./public

ENV NODE_ENV=production
ENV PORT=3050

USER node
EXPOSE 3050

CMD ["node", "server.js"]
