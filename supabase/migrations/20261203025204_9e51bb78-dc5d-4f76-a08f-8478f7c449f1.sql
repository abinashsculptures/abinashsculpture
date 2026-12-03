CREATE POLICY "3d printing references receive uploads"
ON storage.objects
FOR INSERT
TO anon, authenticated
WITH CHECK (
  bucket_id = '3d-printing-enquiries'
  AND name LIKE 'reference/%'
);

CREATE POLICY "3d printing references staff read"
ON storage.objects
FOR SELECT
TO authenticated
USING (
  bucket_id = '3d-printing-enquiries'
  AND public.is_staff(auth.uid())
);