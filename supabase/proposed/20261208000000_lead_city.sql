-- PROPOSED — NOT APPLIED. Needs Krisztina's approval first (AG-128, Agntai Dec 8 round).
-- One statement. Adds an optional city/location to a lead. Nothing is read, written or shown for it until the column exists
-- (the app detects it on load, like the Dec 3 fields). No data is changed; existing rows get NULL.
-- This file is deliberately NOT in supabase/migrations/, so `supabase db push` cannot apply it by accident.
-- After approval: move it into supabase/migrations/ (or paste the statement into the Supabase SQL editor).
ALTER TABLE leads ADD COLUMN IF NOT EXISTS city TEXT;
