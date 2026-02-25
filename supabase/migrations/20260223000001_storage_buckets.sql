-- Create storage buckets
INSERT INTO storage.buckets (id, name, public)
VALUES ('proof-media', 'proof-media', true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO storage.buckets (id, name, public)
VALUES ('avatars', 'avatars', true)
ON CONFLICT (id) DO NOTHING;

-- Storage policies for proof-media bucket
CREATE POLICY "Authenticated users can upload proof media"
  ON storage.objects FOR INSERT
  WITH CHECK (bucket_id = 'proof-media' AND auth.role() = 'authenticated');

CREATE POLICY "Anyone can view proof media"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'proof-media');

-- Storage policies for avatars bucket
CREATE POLICY "Authenticated users can upload their own avatar"
  ON storage.objects FOR INSERT
  WITH CHECK (bucket_id = 'avatars' AND auth.role() = 'authenticated');

CREATE POLICY "Anyone can view avatars"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'avatars');

CREATE POLICY "Users can update their own avatar"
  ON storage.objects FOR UPDATE
  USING (bucket_id = 'avatars' AND auth.uid()::text = (storage.foldername(name))[1]);

CREATE POLICY "Users can delete their own avatar"
  ON storage.objects FOR DELETE
  USING (bucket_id = 'avatars' AND auth.uid()::text = (storage.foldername(name))[1]);
