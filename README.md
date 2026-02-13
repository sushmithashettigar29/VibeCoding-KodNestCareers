# KodNest Careers

Local-first monorepo: modular monolith + worker. See docs/prd for product requirements.

## Quick local setup

1. **Prerequisites**: Node 20+, pnpm 9+, Docker (optional for Postgres/Redis/Mailpit).

2. **Install**:
   ```bash
   pnpm install
   ```

3. **Env**:
   ```bash
   cp .env.example .env
   ```

4. **Start infra** (Postgres, Redis, Mailpit):
   ```bash
   pnpm docker:up
   ```
   Or run `infra/scripts/up-local.sh` if on Unix.

5. **DB** (after Postgres is up):
   ```bash
   pnpm db:generate
   pnpm db:migrate
   ```

6. **Run apps**:
   ```bash
   pnpm dev
   ```

- Web: http://localhost:3000
- Mailpit UI: http://localhost:8025

## Workspace layout

- `apps/web` - Next.js app (auth, dashboard, job tracker, readiness, resume, notifications, analytics).
- `apps/worker` - Background jobs (ingestion, relevance, readiness, resume, notifications, analytics).
- `packages/db` - Prisma schema and client.
- `packages/modules` - Domain modules (auth-profile, job-tracker, readiness, resume, notifications, analytics).
- `packages/ai-gateway` - AI provider routing and fallbacks.
- `packages/events` - Outbox and event publishing.
- `packages/shared` - Types, errors, logger, utils, validators.
- `packages/config` - Env, feature flags, security.

## Scripts

- `pnpm build` - Build all packages.
- `pnpm dev` - Run dev for all apps.
- `pnpm lint` - Lint.
- `pnpm test` - Run tests.
- `pnpm docker:up` / `pnpm docker:down` - Local Docker stack.
