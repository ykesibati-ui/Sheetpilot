# SheetPilot Launch Kit — prototype v0.2

This is a more complete static website and browser-based CSV checker. It is not yet a live SaaS and does not accept payments or create user accounts.

## Run locally
1. Extract the ZIP.
2. Open `index.html` in Chrome, Edge, Firefox or Safari.
3. Click **Try sample data** or upload a CSV under 15 MB.
4. Review the detected issues.
5. Download the checked copy or issue report.

No build tools or API keys are required for the prototype.

## Included
- Responsive landing page and product interface
- Browser-local CSV processing
- Duplicate SKU detection (case-insensitive)
- Missing SKU warning
- Missing product title error
- Invalid/negative price error
- Suspicious stock warning
- Non-HTTP(S) image-link warning
- Preview of first 10 rows
- Download checked CSV and issue report
- Pricing presentation (clearly marked as proposed, not purchasable)
- FAQ, privacy draft, terms draft, SEO metadata
- Supabase SQL starter schema and setup notes

## Current limitations
- CSV only; XLSX not supported
- No accounts, saved history, cloud processing or payment checkout
- No automated emails, analytics or customer-support system
- No Shopify/WooCommerce integration
- No production security review, monitoring, backups or accessibility audit
- No domain has been registered and this project has not been deployed

## Next steps for a real launch
1. Validate the product with a few representative, permissioned sample catalogues.
2. Confirm a specific customer segment and willingness to pay before building advanced features.
3. Choose a hosting provider and a commercial plan that permits business use.
4. Create a Supabase project and apply `supabase/schema.sql`; configure authentication and test row-level security.
5. Add a secure server-side payment integration only after a guardian has helped establish an eligible business/payment account. Never put secret keys in browser code or commit `.env` files.
6. Add subscription entitlements and webhook verification before showing any plan as paid/active.
7. Replace the placeholder domain, contact email and legal drafts. Get qualified legal review for the operator's country and customer markets.
8. Run security, privacy, load, accessibility and backup tests.
9. Deploy, verify the production domain, configure HTTPS, error monitoring and backups.
10. Only then enable paid subscriptions.

## Important
The privacy and terms pages are drafts, not legal advice. They must be updated to reflect the actual deployed service and reviewed before public commercial launch. If the operator is under 18, a parent/guardian must handle the legal and payment-provider requirements. Do not share passwords, secret keys, identity documents or payment details in chat.
