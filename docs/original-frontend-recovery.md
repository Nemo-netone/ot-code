# Original Frontend Recovery

- Recovery date: 2026-07-12
- Production directory: `original-site/`
- Fallback directory: `site/`
- Original source: `frontV3`
- Stable URL: `https://ot-code.pages.dev`
- Database schema: `ot_code`

The production surface preserves the original Vue commerce theme and module vocabulary while using the existing Pages Worker compatibility API. Verified flows include admin and user login, seeded core lists, and temporary news create, update, and delete cleanup.

The original Java/runtime stack is not executed on Cloudflare Pages. Payment, persistent file upload, and production-grade authorization remain outside the public portfolio demo boundary.
