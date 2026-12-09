# Northern CS Ltd — Cloud catalogue website

A modern, mobile-responsive product catalogue for Northern CS Ltd. It is **not an e-commerce store**: there is no cart, checkout, online payment or online ordering. Product pages show product name, photo, description, brand and pack size only. **There are no price fields in the website or database.** Customers call the business to enquire and order.

## Included

- Premium black, charcoal and gold responsive design.
- Product catalogue with category filters and product search.
- Product detail pop-up with image, description, brand and pack size.
- Call-to-enquire buttons for 01924 456200 and 07989 300996.
- Customer enquiry form stored in Supabase.
- Catalogue-aware FAQ assistant (editable FAQs; this initial assistant is rules/FAQ-based, not a generative AI chatbot).
- Private admin login using Supabase Auth.
- Admin can add, edit, publish/hide and delete products; upload product images; manage categories; edit homepage/contact details and images; manage chatbot FAQs; and view/update enquiries.
- Cloud PostgreSQL database and cloud image storage via Supabase.
- Static frontend deployable to Vercel.

## Technology

- HTML, CSS and JavaScript frontend
- Supabase Auth, Postgres, Row Level Security and Storage
- Vercel static hosting

## Important before launch

This is a deployment-ready project scaffold, not a live deployed website. It requires the business's own Supabase project and Vercel account. No credentials are included. The existing domain can be connected after testing. Do not publish the Supabase service-role key; only the project's anon/public key belongs in `config.js`.

## Setup — cloud backend

The owner has already created a Supabase project and run an initial database script. For that existing project, run `supabase-existing-project-migration.sql` in SQL Editor to add the remaining fields and tables this website expects. Do **not** run the original `supabase.sql` over the existing database: it is the standalone schema for a fresh project.

For a brand-new Supabase project only: open **SQL Editor → New query**, paste all of `supabase.sql`, and run it.
3. In **Project Settings → API**, copy the Project URL and `anon` / publishable key.
4. Open `config.js` and replace `YOUR-PROJECT` and `YOUR_SUPABASE_ANON_KEY` with those values. Never paste a `service_role` or secret key into the website.
5. In Supabase **Authentication → Users**, create a separate login for each authorised administrator (for example Yasin and Yunus). Use their own email addresses and secure passwords.
6. After the administrator accounts are created, promote only the confirmed Yasin and Yunus accounts by setting their own profile rows to `role = 'admin'` in a controlled SQL statement. Do not promote public sign-ups. Example (replace the UUID with the exact Auth user UUID):

   ```sql
   update public.profiles set role = 'admin' where id = 'PASTE-AUTH-USER-UUID-HERE';
   ```

7. Test the public catalogue and `/` admin login locally. Add real product data and approved photographs using the dashboard.

## Setup — run locally

Requires Node.js only if you use a local static server; no build step is needed.

- Open the folder in VS Code, or run `python -m http.server 8080` from this folder.
- Visit `http://localhost:8080`.
- Admin login is opened using the **Admin login** link in the footer.

Without valid Supabase config the site displays a safe catalogue setup message and phone contact options.

## Deploy to Vercel

1. Create a GitHub repository and upload the contents of this folder (keep `index.html`, `styles.css`, `app.js`, `config.js`, `supabase.sql` and `assets/` at the repository root).
2. Import that repository into Vercel.
3. Choose **Other** / static site; no build command is required and output directory is `.`.
4. Deploy and test the Vercel preview URL.
5. Add the production domain in Vercel and configure the DNS records shown by Vercel at the domain registrar.
6. In Supabase Authentication URL settings, add the production site URL to the allowed Site URL / Redirect URLs.

## How admins manage the site

1. Visit the website and select **Admin login** in the footer.
2. Sign in with the individual Supabase Auth account created for the administrator.
3. Use Products to add/edit/delete product records and upload images. Enter product name, category, brand, pack size and description. There is intentionally no price input.
4. Use Categories to add, edit, hide or remove catalogue categories.
5. Use Website content to edit the public company information, phone numbers, contact names, address, homepage text and banner/logo images.
6. Use Chatbot FAQs to add and edit approved answers.
7. Use Enquiries to review submitted customer enquiries and update their status.

## Default catalogue categories

Flour, Bakery, Drinks, Potato & Chips, Pizza Boxes, Packaging, Oils, Sauces, Frozen Products, Doner & Kebabs, Burgers, Chilled Products, Cheese & Yogurt, Samosa & Kebab, Appetisers.

## Security and operational notes

- Row Level Security is enabled in `supabase.sql`.
- Public visitors can read only active categories, published products, active FAQs and public site settings. Public visitors can submit enquiries but cannot read them.
- Only user IDs explicitly added to `user_roles` can manage catalogue data or upload images.
- Use separate accounts for Yasin and Yunus; do not share one administrator password.
- Configure Supabase backup/retention for the chosen plan and test restore procedures.
- Add a privacy notice and any required cookie/analytics disclosures before launch.
- Add spam protection/rate limiting to the enquiry form before advertising the site widely.
- The included assistant is a knowledge-base/catalogue FAQ assistant, not a generative LLM service. A true generative AI upgrade requires a server-side AI API key and may have usage costs. It should not claim live stock availability; customers should call to confirm.


## Public pages included in this ZIP

- `index.html` — homepage and catalogue preview.
- `products.html` — searchable catalogue with category filters and product details; reads published product records from Supabase.
- `become-customer.html` — customer application form; submissions are saved with `pending` status in `customer_applications`.
- `about.html` — company overview and contact information.
- `admin.html` — existing admin dashboard.

The customer application form currently saves to Supabase. It does not yet send an email to Yunus. Configure a server-side email service (for example, a Supabase Edge Function with an email provider) before relying on email notifications. Never put an email-provider secret in browser JavaScript.


## Offers page and offers administration
Run `offers-migration.sql` once in the existing Supabase project's SQL Editor. Then use `admin.html` → **Offers Management**. Admins can select an existing catalogue product or create an offer-only item with an image, description and percentage discount. Public offers are displayed at `offers.html`; no product prices are shown.
