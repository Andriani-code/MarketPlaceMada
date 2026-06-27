BEGIN;

-- =========================
-- RECTIFICATION TABLE CATEGORIES
-- =========================

ALTER TABLE categories
ADD COLUMN IF NOT EXISTS icon_name TEXT;

ALTER TABLE categories
ADD COLUMN IF NOT EXISTS color TEXT;

ALTER TABLE categories
ADD COLUMN IF NOT EXISTS bg_color TEXT;

COMMIT;