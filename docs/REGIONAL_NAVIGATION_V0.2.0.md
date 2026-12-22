# TEMAN WARGA v0.2.0 — Regional & Navigation

## Implemented in this milestone
- Four-level cascading region selectors: province, regency/city, district, and village/urban village.
- Bundled Indonesian administrative reference catalogue in `mobile/assets/wilayah/` (CSV), loaded locally without a network request.
- Selecting a parent region filters the next level; changing a parent clears all dependent selections.
- Active region and saved category list persist locally with shared_preferences.
- Explore tab filters service categories by title and subtitle.
- Category cards open detail pages.
- Categories can be bookmarked and reopened from Saved.
- Public reading remains available without login; GPS is not required.
- Unverified public content is not fabricated: detail pages clearly show that verified content is not yet available.

## Important limitations
- Region selection uses the bundled reference dataset. Confirm dataset freshness and licensing/source metadata before production use; regional boundary/name changes must be periodically reconciled with official government references.
- Region selection is local to the device and is not synchronized to a user account or Supabase yet.
- Category details are informational placeholders. Do not treat them as live emergency contacts, public-service instructions, or official announcements.
- No admin authentication, moderation backend, or remote content is included in this milestone.

## Next milestone
Connect region IDs to Supabase read APIs, add dataset provenance/version checks and update procedures, then build verified content management for central and regional administrators. Keep RLS and authorization tests mandatory before deploying any admin write path.
