---
name: Unsplash — short photo IDs don't work as CDN URLs
description: Short IDs from Unsplash search pages need resolving via the photo page to get the real CDN URL
type: feedback
originSessionId: eb1b8366-53b0-4064-b2d1-0157d0af588a
---
Unsplash search results return short photo IDs (e.g. `i2I0_u98Rh4`). These cannot be used directly in CDN URLs like `https://images.unsplash.com/photo-i2I0_u98Rh4` — they return 404.

**Fix:** Fetch `https://unsplash.com/photos/{short-id}` and extract the actual image URL (which is in the long format: `photo-1573209680076-bd7ec7007616`).

**Also:** Some Unsplash photos are hosted at `plus.unsplash.com` (premium tier). These do serve images publicly without auth — just add `plus.unsplash.com` to `next.config.ts` remote patterns alongside `images.unsplash.com`.

**How to apply:** When seeding image URLs from Unsplash, always verify CDN URLs by fetching the photo page rather than constructing URLs from search-page IDs.
