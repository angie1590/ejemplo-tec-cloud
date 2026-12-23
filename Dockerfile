FROM node:24-alpine3.25
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY src ./src

ENV PORT=3000
EXPOSE 3000

USER node
CMD ["node", "src/index.js"]
