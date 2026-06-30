-- Ensure storage buckets exist with proper RLS policies
-- Run this if you get "unauthorized" errors when uploading images.
-- Safe to re-run (idempotent).

-- 1. Create buckets if they don't exist
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
  ('products',  'products',  true, 5242880, ARRAY['image/png', 'image/jpeg', 'image/webp']::text[]),
  ('profiles',  'profiles',  true, 2097152, ARRAY['image/png', 'image/jpeg', 'image/webp']::text[]),
  ('payments',   'payments',  true, 5242880, ARRAY['image/png', 'image/jpeg', 'image/webp']::text[]),
  ('stores',     'stores',    true, 2097152, ARRAY['image/png', 'image/jpeg', 'image/webp']::text[])
ON CONFLICT (id) DO NOTHING;

-- 2. Enable RLS on storage.objects (idempotent)
ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

-- 3. Drop existing policies to re-create them cleanly
DROP POLICY IF EXISTS "Public Access" ON storage.objects;
DROP POLICY IF EXISTS "Authenticated Insert" ON storage.objects;
DROP POLICY IF EXISTS "Own Update" ON storage.objects;
DROP POLICY IF EXISTS "Own Delete" ON storage.objects;

-- 4. Public read access for all buckets
CREATE POLICY "Public Access" ON storage.objects
  FOR SELECT
  USING (bucket_id IN ('products', 'profiles', 'payments', 'stores'));

-- 5. Authenticated users can upload to these buckets
CREATE POLICY "Authenticated Insert" ON storage.objects
  FOR INSERT
  WITH CHECK (
    bucket_id IN ('products', 'profiles', 'payments', 'stores')
    AND auth.role() = 'authenticated'
  );

-- 6. Users can update their own objects
CREATE POLICY "Own Update" ON storage.objects
  FOR UPDATE
  USING (auth.uid() = owner)
  WITH CHECK (auth.uid() = owner);

-- 7. Users can delete their own objects
CREATE POLICY "Own Delete" ON storage.objects
  FOR DELETE
  USING (auth.uid() = owner);

-- 8. Grant necessary permissions to roles
GRANT ALL ON storage.objects TO authenticated, anon;
GRANT ALL ON storage.buckets TO authenticated, anon;
