# SheetPilot launch checklist

## Product validation
- [ ] Interview or observe a small number of e-commerce operators with adult supervision; no need for sales calls if you prefer async feedback.
- [ ] Test with synthetic and permissioned sample CSVs.
- [ ] Measure false positives and missed issues.
- [ ] Confirm which catalogue formats customers actually use.
- [ ] Test files with unusual quoting, commas, newlines, Unicode and large row counts.

## Accounts and infrastructure
- [ ] Parent/guardian assists with eligible account ownership and business setup.
- [ ] Choose commercial hosting; verify plan terms.
- [ ] Create Supabase project.
- [ ] Apply `supabase/schema.sql`.
- [ ] Configure email authentication and redirect URLs.
- [ ] Configure server-side secret storage.
- [ ] Set up monitoring, backups and incident response.

## Billing
- [ ] Parent/guardian confirms a payment provider and eligibility.
- [ ] Create products/prices in the provider dashboard.
- [ ] Implement server-side checkout session creation.
- [ ] Implement signed webhook verification.
- [ ] Grant/revoke entitlements from verified subscription events only.
- [ ] Test successful payment, cancellation, failed renewal, refund and duplicate webhook.
- [ ] Publish clear cancellation/refund terms.

## Legal and privacy
- [ ] Replace every placeholder in privacy and terms pages.
- [ ] Identify the legal operator and contact.
- [ ] Confirm data processing, retention, deletion and international transfer practices.
- [ ] Obtain qualified legal review for relevant jurisdictions.
- [ ] Confirm age and guardian requirements before any public paid launch.

## Launch
- [ ] Register a domain through a guardian-approved registrar.
- [ ] Configure DNS and HTTPS.
- [ ] Update canonical URL and sitemap.
- [ ] Test mobile, keyboard and screen-reader use.
- [ ] Run security and load tests.
- [ ] Confirm the live site matches the privacy notice.
- [ ] Start with a limited beta; do not promise perfect data validation.
