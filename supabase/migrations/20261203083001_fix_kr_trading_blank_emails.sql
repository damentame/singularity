-- ─── Follow-up to 20261203080001: some invites to KR Trading had no email at ───
-- ─── all, not "kia@gmail.com" ────────────────────────────────────────────────
-- The previous fix only matched the literal string kia@gmail.com. Several real
-- invitations addressed to "KR trading" were created via the old Sourcing-tab
-- flow before Supplier Email was required, leaving supplier_email blank - those
-- never matched the kia@gmail.com fix and are still invisible to the real
-- account. Catch every KR Trading batch that isn't already correct.

update public.rfq_batches
set supplier_email = 'kiaranre@gmail.com'
where lower(trim(supplier_name)) = 'kr trading'
  and supplier_email is distinct from 'kiaranre@gmail.com';
