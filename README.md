# The Blush Society — reconstructed starter

This is a recreated starter project, not the exact original source folder. It includes a responsive pink planner interface, Supabase email/password sign-up and sign-in, daily tasks, notes, mood pixels, a period-date log, and baking-business notes.

## Important limitations
Planner entries currently save in this browser's local storage. Supabase authentication is wired, but cross-device syncing of planner entries is **not implemented yet**. The SQL schema creates a secure per-user table as the foundation for that next step. Do not treat entries as cloud-synced until sync is implemented and tested.

## Configure Supabase
1. Copy `.env.example` to `.env`.
2. Fill in `VITE_SUPABASE_URL` and `VITE_SUPABASE_PUBLISHABLE_KEY`.
3. In Supabase SQL Editor, run `supabase/schema.sql`.
4. Configure your Supabase Auth site URL and redirect URLs for the deployed website.

## Run
Install Node.js, then run:
- `npm install`
- `npm run dev`
- `npm run build`

## Netlify
Build command: `npm run build`
Publish directory: `dist`

Important: this is a Vite browser app, so its environment variable names must start with `VITE_`. The Netlify variables previously entered as `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` will not automatically be read by this frontend. Add `VITE_SUPABASE_URL` and `VITE_SUPABASE_PUBLISHABLE_KEY` in the hosting environment. Never expose a Supabase secret/service-role key in browser code.
