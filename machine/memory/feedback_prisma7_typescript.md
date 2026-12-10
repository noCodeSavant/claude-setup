---
name: Prisma 7 — TypeScript map callback typing pattern
description: Prisma 7 doesn't export the Prisma namespace; use typeof array[number] for map callbacks
type: feedback
originSessionId: eb1b8366-53b0-4064-b2d1-0157d0af588a
---
In Prisma 7, `import { Prisma } from "@prisma/client"` doesn't work — the `Prisma` namespace is not exported. Vercel's strict TypeScript build catches implicit `any` types in `.map()` callbacks.

**Fix pattern:** Annotate the callback parameter as `typeof array[number]`:
```ts
offers.map((offer: typeof offers[number]) => ( ... ))
listings.map((listing: typeof listings[number]) => ( ... ))
```

**Why:** Prisma 7 changed the generated client API. The array returned by `findMany` is fully typed, so `typeof array[number]` extracts the element type without needing the Prisma namespace.

**How to apply:** Whenever writing `.map()` over a Prisma query result in a server component, use this pattern to avoid implicit-any errors in strict mode builds.
