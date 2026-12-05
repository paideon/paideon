# Paideon

Paideon is a school management system. The repository is a pnpm/Nx monorepo
containing the API, portal, and shared packages.

See [PROJECT_CHECKLIST.md](./PROJECT_CHECKLIST.md) for the initial engineering
inventory and completion tracker. Product behavior is defined by the notes in
`../SMS/`.

## Requirements

- Node.js 24.9 or later
- pnpm 11.28.5
- Docker Compose, for the local PostgreSQL service

## Local setup

1. Install dependencies:

   ```sh
   pnpm install --frozen-lockfile
   ```

2. Create the local environment file and replace the example credentials and
   JWT secrets with local values:

   ```sh
   cp .env.example .env
   ```

   Keep `DATABASE_URL` consistent with `DB_USER`, `DB_PASSWORD`, `DB_NAME`, and
   `DB_PORT` in `.env`.

3. Start PostgreSQL:

   ```sh
   docker compose -f infrastructure/docker/docker-compose.yml up -d postgres
   ```

4. Generate the Prisma client:

   ```sh
   pnpm db:generate
   ```

5. Apply the migrations and seed the local school, system roles, super admin,
   and librarian:

   ```sh
   pnpm db:migrate
   pnpm db:seed
   ```

   Set the `PAIDEON_SEED_*` values in `.env` before seeding. Use separate,
   strong passwords for the super admin and librarian. The seed has no
   default credentials and is idempotent.

## Run locally

Start the API and portal in separate terminals:

```sh
pnpm dev:api
```

```sh
pnpm dev:portal
```

The API listens on port `3001` with routes under `/api`; the portal listens on
port `3000`. Set `PORT`, `PORTAL_URL`, and `NEXT_PUBLIC_API_URL` in `.env` if
you need different local addresses.

## Library smoke test

The smoke test requires a running API, local PostgreSQL, and prepared test
records. Set `LIBRARIAN_EMAIL` and `LIBRARIAN_PASSWORD` in `.env` for a local
test account, then run:

```sh
pnpm smoke:library
```

The script has no default password and must only be run against local test
data.

## Checks

```sh
pnpm format:check
pnpm lint
pnpm typecheck
pnpm test
pnpm build
```
