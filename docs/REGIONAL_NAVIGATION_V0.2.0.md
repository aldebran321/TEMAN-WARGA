# TEMAN WARGA v0.2.0 — Regional & Navigation

## Implemented in this milestone
- Manual four-level region entry: province, regency/city, district, and village/urban village.
- Active region and saved category list persist locally with shared_preferences.
- Explore tab filters service categories by title and subtitle.
- Category cards open detail pages.
- Categories can be bookmarked and reopened from Saved.
- Public reading remains available without login; GPS is not required.
- Unverified public content is not fabricated: detail pages clearly show that verified content is not yet available.

## Important limitations
- Region fields accept manually entered values. The example Banten / Kabupaten Tangerang / Curug / Curug Wetan is a convenience example, not a complete official Indonesian administrative-region catalogue.
- Region selection is local to the device and is not synchronized to a user account or Supabase yet.
- Category details are informational placeholders. Do not treat them as live emergency contacts, public-service instructions, or official announcements.
- No admin authentication, moderation backend, or remote content is included in this milestone.

## Next milestone
Connect the reviewed regional reference dataset and Supabase read APIs, then build verified content management for central and regional administrators. Keep RLS and authorization tests mandatory before deploying any admin write path.
