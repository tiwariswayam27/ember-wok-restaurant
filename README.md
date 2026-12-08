# EMBER & WOK
A premium restaurant website starter built with React, TypeScript and Vite. Design direction inspired by the supplied premium restaurant reference, with original EMBER & WOK branding and content.

## Included
- Responsive restaurant landing page with editorial hero, story, menu, gallery-style imagery and visit section
- Menu category filters and a local cart preview
- Reservation form with Supabase insert support
- Local browser-storage fallback for reservation form testing
- Supabase SQL schema and basic Row Level Security policies
- Reduced-motion support and mobile navigation

## Run locally
Requires Node.js 20.19+ or 22.12+.
```bash
npm install
npm run dev
```
Open the local URL printed by Vite.

## Connect Supabase
1. Create a Supabase project.
2. Run `supabase/schema.sql` in the SQL Editor.
3. Copy `.env.example` to `.env`.
4. Set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`.
5. Restart the Vite dev server.

The public form only inserts reservation requests. Keep reservation reads and admin actions behind authenticated server-side or role-checked policies. The cart is a UI preview only. Authentication, admin dashboard, payment processing, email notifications and production booking confirmation are not included in this first phase.

## Brand details to customize
Replace the sample restaurant location, phone, email, opening hours, menu, prices and photography before launch. Sample menu prices are illustrative.