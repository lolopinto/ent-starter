# ent-starter

Select **Use this template** on GitHub, then clone your copy. Install Node 24
and Docker with the Compose plugin. Run `npm ci` in the project directory.

## Build and run

1. Choose [local PostgreSQL](#local-postgresql), [PostgreSQL in Docker](#postgresql-in-docker)
   or [SQLite](#sqlite) below.
2. Create `src/schema/user_schema.ts` with your first schema.

   ```ts
   import { EntSchema, StringType } from "@snowtop/ent/schema";

   export default new EntSchema({
     fields: {
       firstName: StringType(),
       lastName: StringType(),
     },
   });
   ```

3. Run `npm run codegen` after schema changes.
4. Run `npm run compile` after code changes, then `npm start`. The server runs
   from `dist/graphql/index.js`. Visit [GraphiQL](http://localhost:4000/graphql)
   or check [server health](http://localhost:4000/healthz).

See the [Ent introduction](https://ent.dev/docs/intro#your-first-schema) for more examples.

## TypeScript and codegen

The starter compiles with the project's `tsc`. Use relative paths for local
imports, such as `import { UserBase } from "./internal"` in `src/ent/user.ts`.
The `relativeImports` setting in `ent.yml` asks the bundled CLI to generate
relative paths too. Node can load the emitted JavaScript directly.

Put Jest tests under `src/` with a `.test.ts` suffix. `npm test` compiles the
project and runs the emitted tests in `dist/`.

The development image includes `tsent` v0.3.12. Keep TypeScript 5.9.3 with
`@snowtop/ent` 0.2.17 because this CLI uses `ts-node` for codegen. If you run
`tsent` locally, set `TSENT_USE_LOCAL=1` and `DB_CONNECTION_STRING` and use
the same CLI version. Upgrade the CLI and Ent package together. After changing
the base image in `develop.Dockerfile`, run `npm run rebuild-image`.

## Local PostgreSQL

Run `createdb ent-starter`. Adjust `DB_CONNECTION_STRING` in
`docker-compose.dev.yml` if your database name or credentials differ.

## PostgreSQL in Docker

Uncomment the `db` service in `docker-compose.dev.yml`. In the `app` service,
replace the local connection string with the provided connection string for
the `db` host. Add `postgres_data/` to `.gitignore` if you use the example
volume. Start the database and check that it is ready before running codegen.

```sh
docker compose -f docker-compose.dev.yml up -d db
docker compose -f docker-compose.dev.yml exec db pg_isready -U postgres
```

Run `docker compose -f docker-compose.dev.yml down` to stop the services.

## SQLite

Select the SQLite connection string in `docker-compose.dev.yml`. Install
the native dependency inside the development container so it matches the
platform that runs the server.

```sh
docker compose -f docker-compose.dev.yml run --rm app npm install better-sqlite3
```

Repeat the container install after replacing `node_modules` on the host.
