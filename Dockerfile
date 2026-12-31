FROM ghcr.io/lolopinto/ent:v0.3.16-nodejs-24-slim

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --include=dev
COPY . .
RUN npm run compile && npm prune --omit=dev

ENV NODE_ENV=production
ARG DB_CONNECTION_STRING=$DB_CONNECTION_STRING
ENV DB_CONNECTION_STRING=$DB_CONNECTION_STRING

RUN tsent upgrade

CMD ["node", "dist/graphql/index.js"]
