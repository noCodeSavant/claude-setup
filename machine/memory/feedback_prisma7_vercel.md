---
name: Prisma 7 on Vercel — must run prisma generate
description: Vercel builds fail with "no exported member PrismaClient" unless postinstall runs prisma generate
type: feedback
originSessionId: eb1b8366-53b0-4064-b2d1-0157d0af588a
---
Always add `"postinstall": "prisma generate"` to `package.json` scripts when deploying a Prisma 7 project to Vercel.

**Why:** Prisma 7 generates the client to `node_modules/.prisma/client` at generate-time, not at install-time. Vercel only runs `npm install` then `next build` — without a postinstall hook, `@prisma/client` has no `PrismaClient` export and the TypeScript build fails.

**How to apply:** Any Next.js + Prisma 7 project going to Vercel needs this in scripts before the first deploy. Also applies to other CI/CD environments that don't run `prisma generate` explicitly.
