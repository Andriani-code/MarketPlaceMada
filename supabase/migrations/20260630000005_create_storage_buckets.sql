-- Create storage buckets for marketplacemada
-- Run this in the Supabase SQL Editor

-- Insert buckets into storage.buckets
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
  ('products', 'products', true, 5242880, ARRAY['image/png', 'image/jpeg', 'image/webp']::text[]),
  ('profiles', 'profiles', true, 2097152, ARRAY['image/png', 'image/jpeg', 'image/webp']::text[]),
  ('payments', 'payments', true, 5242880, ARRAY['image/png', 'image/jpeg', 'image/webp']::text[]),
  ('stores', 'stores', true, 2097152, ARRAY['image/png', 'image/jpeg', 'image/webp']::text[])
ON CONFLICT (id) DO NOTHING;

-- Enable RLS on storage.objects (if not already)
ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

-- Allow public access to read all objects in these buckets
CREATE POLICY "Public Access" ON storage.objects
  FOR SELECT
  USING (bucket_id IN ('products', 'profiles', 'payments', 'stores'));

-- Allow authenticated users to insert objects
CREATE POLICY "Authenticated Insert" ON storage.objects
  FOR INSERT
  WITH CHECK (
    bucket_id IN ('products', 'profiles', 'payments', 'stores')
    AND auth.role() = 'authenticated'
  );

-- Allow users to update their own objects
CREATE POLICY "Own Update" ON storage.objects
  FOR UPDATE
  USING (auth.uid() = owner)
  WITH CHECK (auth.uid() = owner);

-- Allow users to delete their own objects
CREATE POLICY "Own Delete" ON storage.objects
  FOR DELETE
  USING (auth.uid() = owner);
