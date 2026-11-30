# ClipForge web app foundation

Mobile-friendly Next.js project for a barber-only video SaaS. Includes a marketing page, signup/login UI, customer dashboard, private-upload client flow, database schema, a server-side render-request starter, and a Stripe webhook starter.

## Important status
This is an implementation foundation, **not a completed production SaaS**. It is not deployed, and the live AI editing pipeline, render-completion webhook, billing checkout, server-side usage enforcement, monthly resets, and production security review still need completing. Do not publish payment links or accept subscriptions until all customer fulfillment is implemented and tested.

The render endpoint uses a Creatomate template with a video element named `Source-Video`. A template renderer does not itself identify the best haircut highlights; automated highlight selection needs a separate video-analysis workflow. Only use commercially licensed music.

## Setup
1. Install Node.js 20+ on a computer.
2. Create a Supabase project at https://supabase.com/.
3. Run `supabase/schema.sql` in Supabase SQL Editor.
4. Create a **private** Storage bucket named `barber-videos`. Add policies so authenticated users can only access objects in their own user-ID folder.
5. Copy `.env.example` to `.env.local`; add Supabase project URL and anon key. Keep service-role keys server-side only.
6. Run `npm install` and `npm run dev`.

## Video rendering
Create a 9:16 template in https://creatomate.com/ with a video element named exactly `Source-Video`. Add `CREATOMATE_API_KEY` and `CREATOMATE_TEMPLATE_ID` to server environment variables. Before launch, implement a signed webhook that verifies completed renders and copies output to your own storage. Render URLs may be temporary.

## Stripe
Checkout creation is intentionally not enabled. Before taking payments, implement authenticated checkout sessions using the actual Stripe Price IDs, attach the Supabase user ID and plan to session metadata, verify webhook events, handle failed payments/cancellations/refunds, and enforce allowances on the server. Never expose secret keys in `NEXT_PUBLIC_` variables.

## Production checklist
- Server-side plan limits and monthly allowance reset
- Signed upload/download URLs and file size/duration validation
- Render completion webhook and durable output storage
- Error handling, rate limits and abuse protection
- Privacy policy, terms, cookie notice, retention/deletion process and support contact
- Mobile/desktop and payment lifecycle testing
