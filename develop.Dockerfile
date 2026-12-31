FROM ghcr.io/lolopinto/ent:v0.3.16-nodejs-24-dev

WORKDIR /app

COPY . .

CMD ["node", "--inspect=0.0.0.0", "dist/graphql/index.js"]
