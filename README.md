
# anima

Twin of wish: dusty blue, elephant icon, and a songs tab (Spotify links) instead of notes.
It uses the same Supabase project as wish but its own tables (`anima_songs`, `anima_push`, `anima_pings`)
and its own function (`anima-ping`), so nothing mixes between the two apps.

## Setup (once)

1. **Tables** – Supabase → SQL Editor → paste `schema.sql` → Run.
2. **Function** – from this folder:

   ```
   supabase functions deploy anima-ping --no-verify-jwt --project-ref dnmudtsrnbwdhnncncfa
   ```

   It reuses the project's existing `VAPID_PUBLIC_KEY` / `VAPID_PRIVATE_KEY` secrets (the ones wish-ping uses),
   so `config.js` stays as is. If wish-ping's secrets have different names, rename them in
   `supabase/functions/anima-ping/index.ts`.
3. **Host** – put this folder on its own URL (e.g. a second Netlify/Vercel/GitHub Pages site), open it on
   both phones, Share → Add to Home Screen, then tap the bell to turn on notifications.
