# مفرداتي — deployment notes (for Claude Code)

## What this is
A single-page progressive web app (index.html + manifest.json + sw.js + icons). No build step.
1,249 Arabic words are embedded in index.html (`const W=[...]`). UI is Arabic only.

## Supabase (already wired in index.html → CONFIG)
- Project: "mi096684's Project", id `xhfdhgdhcjiqnvtzpytj`, region `ap-northeast-1`
- URL: `https://xhfdhgdhcjiqnvtzpytj.supabase.co`
- Uses ONLY the publishable key (`sb_publishable_...`), sent as the `apikey` header to PostgREST.
- NEVER place the secret key (`sb_secret_...`) in any file of this app. The owner was advised to rotate it, since it was shared in a chat.
- Table: `word_progress` — create it with `schema.sql`.
- Writes: `POST /rest/v1/word_progress?on_conflict=word_id` with `Prefer: resolution=merge-duplicates`.
- Progress is also kept in localStorage and queued while offline; it syncs on reconnect.

## Steps
1. Run `schema.sql` in the Supabase SQL editor.
2. Deploy this folder to any HTTPS static host (Netlify, Vercel, Cloudflare Pages, GitHub Pages).
3. Open the URL on the phone → "Add to Home Screen". Reinstalling keeps progress, because it lives in Supabase.

## Optional hardening (if asked)
- Add Supabase Auth (email magic link) and change the RLS policies to `auth.uid() = user_id`.
