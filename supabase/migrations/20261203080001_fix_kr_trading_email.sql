-- ─── One-time data fix: KR Trading's contact email was entered wrong ───────────
-- KR Trading's account logs in with kiaranre@gmail.com (confirmed via
-- create_general_inquiry's server-side email resolution), but their public
-- profile's contact_email field was set to the similar-looking kia@gmail.com.
-- Any invite addressed to that typo'd address - whether typed by a coordinator
-- into the Sourcing tab or read off the public profile - never reaches the real
-- account, since visibility is matched on auth.email() exactly.

update public.service_providers
set contact_email = 'kiaranre@gmail.com'
where contact_email = 'kia@gmail.com';

update public.rfq_batches
set supplier_email = 'kiaranre@gmail.com'
where supplier_email = 'kia@gmail.com';
