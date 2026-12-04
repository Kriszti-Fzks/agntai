-- Structured date / referral fields on leads (Q3).
-- NOT APPLIED — review first, then run with `supabase db push` or the SQL editor.
-- Netlify deploys this repo as a static site (no build step, no Supabase
-- migration plugin). Putting this file in supabase/migrations does NOT
-- apply it on deploy. The app in this PR does not read or write these columns.
--
-- Additive and nullable only. No drops, no renames, no backfill.
-- Existing rows stay as they are (new columns are NULL). Existing RLS on
-- public.leads continues to cover the new columns; no new table is created.

ALTER TABLE leads ADD COLUMN IF NOT EXISTS notes_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS next_step_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS follow_up_date DATE;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS lease_end DATE;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS referrer TEXT;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS contract_deadlines JSONB;

COMMENT ON COLUMN leads.notes_updated_at IS 'When the lead notes were last changed. Used to resolve relative dates in notes from the day they were written.';
COMMENT ON COLUMN leads.next_step_updated_at IS 'When the Next Step text was last changed. Used to resolve relative dates in the Next Step from the day they were written.';
COMMENT ON COLUMN leads.follow_up_date IS 'Follow-up date the agent set (e.g. on Add Lead). Display and scheduling source of truth, once the app is wired up.';
COMMENT ON COLUMN leads.lease_end IS 'Lease end date, when known, so the app does not have to parse it from notes.';
COMMENT ON COLUMN leads.referrer IS 'Name (and optional relation) of the person who referred this lead, when known.';
COMMENT ON COLUMN leads.contract_deadlines IS 'Deadlines mentioned before (or without) a transaction, as a JSON array of {type, date, label} objects. Example: [{"type":"inspection","date":"2026-12-08","label":"Inspection Deadline"}]. In-escrow deadlines already live on the transactions table.';
