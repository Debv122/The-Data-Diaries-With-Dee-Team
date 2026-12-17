# Feedback, Technical Architecture, Cost Breakdown & Execution Plan

This document captures the latest product/UI feedback, the technical architecture and cost estimate required to scale **The Data Diaries With Dee** (including full course rendering, backend, auth, and community onboarding), the freemium course-locking plan (**Stripe + Mobile Money**), and our phased execution roadmap.

---

## 1. Captured Feedback & Action Items

### A. Team Section (`index.html`)
1. **Deborah's Name & Role**
   - Update Deborah's full name to: **`[TO CONFIRM — left blank in feedback; currently "Adeolu Deborah (Dee)" / "Adeolu Deborah Boluwatife"]`**
   - Update Deborah's role to: **`Founder & Project Lead`** (currently `Founder & Community Management`).
2. **Round Frame for Team Images**
   - Convert `.team-portrait` / team avatars to circular/round frames (`border-radius: 50%`, `aspect-ratio: 1 / 1`, `object-fit: cover`, centered alignment, subtle ring/border styling).
3. **Add Amara Florence Okeke**
   - Add **Amara Florence Okeke** as the 6th team member (gives a clean balanced 3×2 desktop grid).
   - Photo: **Received** (attached portrait).
   - Still needed: Role/title, short role description, and optional LinkedIn URL.
4. **Role Description Effect**
   - Implement the interactive role description effect inspired by: `https://global-sustainability-challengesola.vercel.app/#team` (to be inspected and replicated cleanly in CSS/JS across all team cards, with mobile tap support).

### B. Partners Section (`index.html`)
5. **Add 3rd and 4th Partner Cards**
   - Current partners: **Kambria · SIIA** and **She Informed Initiative**.
   - **3rd Partner Logo:** **Received** (blue & gold shield crest with *"TRUST · EXCELLENCE · PUBLIC VALUE"*).
   - **4th Partner Logo:** **Not yet received** (only 2 images were attached: Amara's portrait + 1 partner crest).
   - Still needed: 4th partner image, plus official organisation names and one-line subtitles for both Partner #3 and Partner #4.

### C. Footer & Contact (`index.html`)
6. **Footer Contact Link & Form Email**
   - Update the footer email link and visible address from `Thedatadiarieswithdee@gmail.com` to **`datadiarieswithdee@gmail.com`** (`mailto:datadiarieswithdee@gmail.com`).
   - Verify/update the contact form delivery target (`#contact-form`, currently Formspree `https://formspree.io/f/xykownqg`) so submissions route directly to **`datadiarieswithdee@gmail.com`**.

### D. Community Integration During Courses
7. **Joining the Community While Taking the Course**
   - Learners taking courses should be seamlessly invited to join the Data Diaries community without leaving their learning flow:
     - Add a **"Join Community"** opt-in checkbox during account signup (`login.html`) and a community membership status card in `account.html`.
     - Add a subtle **"Join Community"** button/banner inside the persistent course bottom bar (`auth.js` `#dd-bar`) and at the end of free preview modules (e.g., after completing Module 1 / Module 3) linking directly to WhatsApp / LinkedIn / Community Hub + recording opt-in in Supabase.

---

## 2. Technical Architecture & Cost Breakdown

### Current Stack Snapshot (Already in Repo)
- **Frontend & Course Catalog:** Static HTML/CSS/JS hosted on **Vercel** (`https://datadiarieswithdee.vercel.app`), containing **4 courses** (`course-01`, `course-02`, `course-03`, `course-cyber`) across **~35+ HTML module & capstone pages**.
- **Auth & Database:** **Supabase** is already wired in `auth.js` and `supabase/schema.sql` (`progress` and `submissions` tables with Row Level Security, plus Google OAuth support).
- **Important Security Gap Today:** Course modules are currently static `.html` files in the public repository, and `auth.js` hides gated modules using CSS (`display: none`). While fine for a free-account gate, **a paid course cannot rely solely on client-side CSS hiding** because anyone could view source or disable JavaScript to read locked modules.

### Recommended Production Stack & Services

| Layer | Recommended Service | Purpose | MVP / Launch Cost | Growth / Scale Cost |
| :--- | :--- | :--- | :--- | :--- |
| **Hosting & Serverless APIs** | **Vercel** (Hobby → Pro) | Hosts static site + serverless API routes (`/api/checkout`, `/api/webhook`, `/api/lesson`) for payments and protected course delivery. | **\$0 / mo** (Hobby — note: commercial production should move to Pro once revenue starts) | **\$20 / mo** (Vercel Pro) |
| **Database, Auth & Edge Functions** | **Supabase** (Free → Pro) | PostgreSQL DB (`profiles`, `progress`, `submissions`, `enrollments`, `payments`, `community_members`), Email + Google Auth, RLS, Storage. | **\$0 / mo** (Free: 500 MB DB, 50K MAUs, 5 GB bandwidth — pauses after 7 days of inactivity) | **\$25 / mo** (Pro: 8 GB DB, 100K MAUs, no pausing, daily backups) |
| **Google OAuth (Sign in with Google)** | **Google Cloud Console** | One-click Google Sign-In wired into Supabase Auth. | **\$0 / mo** (Free) | **\$0 / mo** (Free) |
| **Global Payments (Cards / Apple Pay / Google Pay)** | **Stripe** | International card payments (USD/GBP/EUR) via Stripe Checkout + Webhooks. | **\$0 / mo fixed** (2.9% + \$0.30 per successful card charge) | **\$0 / mo fixed** (pay-as-you-go fees) |
| **Mobile Money & Local Payments (Ghana / Africa)** | **Paystack** *(Recommended)* or **Flutterwave** / **Hubtel** | **MTN MoMo, Telecel Cash, AirtelTigo Money**, and local Ghana/Africa cards in **GHS** via hosted checkout + webhooks. | **\$0 / mo fixed** (~1.95% local Ghana transactions on Paystack; ~3.8% intl) | **\$0 / mo fixed** (pay-as-you-go fees) |
| **Contact Form & Transactional Emails** | **Resend** (or Formspree) | Contact form routing to `datadiarieswithdee@gmail.com`, payment receipts, course unlock emails, community welcome emails. | **\$0 / mo** (Resend Free: 3,000 emails/mo; Formspree Free: 50 submissions/mo) | **\$20 / mo** (Resend Pro: 50,000 emails/mo) |
| **Custom Domain & DNS** | Domain registrar (e.g., Namecheap / Cloudflare) | `thedatadiarieswithdee.com` + branded email authentication (SPF/DKIM for Resend). | **~\$12–\$15 / yr** (if not already owned) | **~\$12–\$15 / yr** |
| **Course Media / Video Hosting *(Optional, if adding video lessons)*** | **Bunny Stream** or **Cloudflare Stream** (or unlisted YouTube for free tier) | Fast, protected video streaming across Africa with low bandwidth cost (avoid storing large videos directly in Git/Vercel). | **\$0 / mo** (if text/interactive HTML only) or **~\$5 / mo** (Cloudflare/Bunny) | **\$5–\$20 / mo** depending on watch hours |

### Total Estimated Monthly Cost
- **Phase 1–2 (MVP Launch / First Paying Cohort):** **\$0 / month fixed** (Vercel Hobby + Supabase Free + Google OAuth + Resend Free + Paystack/Stripe pay-per-transaction fees) + domain renewal (~\$12/yr).
- **Phase 3 (Active Paid Cohorts — Recommended Production):** **~\$25–\$45 / month** (Supabase Pro \$25/mo so the DB never pauses + Vercel Pro \$20/mo when commercial traffic grows) + payment transaction fees.

### Course Rendering Architecture (Handling the Full Course Catalog)
Because there are 4 full courses (~35+ module files, some up to ~500 KB like `course-03-module-03.html`), we should handle rendering in two stages:
1. **Free Modules (Modules 1–2 or 1–3):** Keep as fast, SEO-friendly static HTML pages on Vercel (instant load, zero serverless cost).
2. **Locked / Paid Modules (Modules 4–10 + Capstone):**
   - **Stage A (Fast Launch):** Gate via `auth.js` checking `public.enrollments` in Supabase (`status = 'active'`). Shows a clean **🔒 Unlock Full Course** paywall card with **Pay with Mobile Money (GHS)** and **Pay with Card (Stripe)**.
   - **Stage B (True Server-Side Protection — Recommended before scaling):** Move paid module body content out of public static HTML into either:
     - Private **Supabase Storage** buckets or a `course_modules` Postgres table, served via a Vercel Serverless Function (`/api/module?course=03&unit=module-04`) that validates the user's Supabase JWT + active enrollment before returning the HTML; **OR**
     - Migrate the course shell into a lightweight **Next.js / Astro** app on Vercel with server-side rendering (SSR) so locked modules are never shipped to unauthenticated/unpaid browsers.

---

## 3. Freemium & Payment-Lock Plan 🔒 (Stripe + Mobile Money)

### Access Tiers
| Tier | What's Included | Requirement |
| :--- | :--- | :--- |
| **Free Preview** | Course overview + **Modules 1–2** (or **1–3**, configurable via `FREE_MODULES`) | No payment (optional free account for progress saving & community join) |
| **Locked Modules 🔒** | **Modules 4–10 + Capstone Project + Certificate + Community Cohort Access** | One-time course payment (or bundle/subscription) verified via **Stripe** or **Paystack (Mobile Money)** |

### Database Schema Additions (`supabase/schema.sql`)
1. `public.courses` — `id`, `slug`, `title`, `price_ghs`, `price_usd`, `free_module_count`, `is_active`
2. `public.enrollments` — `id`, `user_id`, `course_id`, `status` (`active` | `revoked`), `granted_via` (`stripe` | `paystack_momo` | `manual`), `granted_at`
3. `public.payments` — `id`, `user_id`, `course_id`, `provider` (`stripe` | `paystack`), `provider_ref`, `amount`, `currency` (`GHS` | `USD`), `status` (`pending` | `paid` | `failed`), `created_at`
4. `public.community_members` — `id`, `user_id`, `email`, `full_name`, `joined_from_course`, `whatsapp_opt_in`, `created_at`

> **Security Rule (RLS):** Users can `SELECT` their own `enrollments` and `payments`, but **cannot** `INSERT` or `UPDATE` `enrollments` from the browser. Only verified backend webhooks (using the Supabase `service_role` key on the server) can insert an `active` enrollment after payment confirmation.

### Payment & Unlock Flow
```mermaid
flowchart LR
  A["Learner clicks Locked Module 🔒"] --> B["Paywall Modal: Stripe (Card) or Paystack (MoMo)"]
  B --> C["Vercel API creates Checkout Session"]
  C --> D["User completes Card / MTN MoMo / Telecel Cash payment"]
  D --> E["Payment Provider sends Webhook to /api/webhook"]
  E --> F["Server verifies signature & writes active row to Supabase enrollments"]
  F --> G["Learner redirected back -> Module Unlocked Automatically"]
```

---

## 4. Phased Execution Roadmap

### Phase 1 — Immediate Website & Brand Updates (Completed)
- [x] Confirm Deborah's exact full name (**Adeolu Deborah Boluwatife ("Dee")**) and update her role to **Founder & Project Lead**.
- [x] Apply circular/round portrait frames (`border-radius: 50%`) to all Team cards.
- [x] Inspect `https://global-sustainability-challengesola.vercel.app/#team` and replicate the role description hover/focus-within expand & chevron-rotate reveal effect across all Team cards.
- [x] Save Amara Florence Okeke's photo (`IMAGES/team/amara.jpg`) and add her Team card (**Curriculum Lead**).
- [x] Save 3rd & 4th partner logos (`IMAGES/partners/public-value-partner.jpg` and `IMAGES/partners/grabbit-express.jpg`) and add both cards (**Public Value Academy** & **Grabbit Express**) to **Our Partners**.
- [x] Update footer contact link to `datadiarieswithdee@gmail.com`.
- [x] Commit & push to `origin/main`.

### Phase 2 — Community Integration Inside Courses (1 Session)
- [ ] Add `community_members` table to `supabase/schema.sql`.
- [ ] Add community opt-in during signup (`login.html`) and community hub card in `account.html`.
- [ ] Add **"Join the Community"** prompt inside `auth.js` course progress bar & end-of-free-module banner.
- [ ] Commit & push to `origin/main`.

### Phase 3 — Freemium Lock UI & Payment Infrastructure (2–3 Sessions)
- [ ] Add `courses`, `enrollments`, and `payments` tables + strict RLS policies to `supabase/schema.sql`.
- [ ] Set up **Paystack** (Ghana Mobile Money: MTN MoMo, Telecel Cash, AirtelTigo Money) and **Stripe** (international cards) accounts and API keys in Vercel Environment Variables.
- [ ] Build Vercel Serverless Functions:
  - `/api/checkout-stripe`
  - `/api/checkout-paystack`
  - `/api/webhook-stripe`
  - `/api/webhook-paystack`
- [ ] Update `auth.js` and `courses.html` to display **Free** vs **🔒 Locked** badges and launch the unlock checkout modal.
- [ ] Test end-to-end with Stripe Test Cards and Paystack Test Mobile Money.

### Phase 4 — Server-Side Course Content Protection (1–2 Sessions)
- [ ] Move paid module content (Modules 4–10 + Capstones) behind an authenticated Vercel API route (`/api/module`) backed by private Supabase Storage / Postgres so locked content cannot be bypassed via View Source.
- [ ] Add admin manual-unlock tool (for scholarship / corporate cohort students).

---

## 5. Quick Inputs Needed Before Executing Phase 1

1. **Deborah's exact full name** (the quotes in your message were empty `""` — should it be `Adeolu Deborah Boluwatife` or another format?).
2. **Amara Florence Okeke's role/title, short bio, and LinkedIn URL** (if she has one).
3. **3rd & 4th Partner details:**
   - Name & subtitle for the **3rd partner** (the *"TRUST · EXCELLENCE · PUBLIC VALUE"* blue/gold crest).
   - **Image**, name & subtitle for the **4th partner** (only 2 images came through in the last message).
4. **Pricing & Free-Module Split (for Phase 3):** How many modules per course should stay free (e.g., Modules 1–2 or Modules 1–3), and what is the planned price per course in **GHS** and **USD**?
