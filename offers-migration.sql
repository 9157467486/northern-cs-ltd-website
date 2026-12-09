-- Northern CS Ltd: offers management. Run once in Supabase SQL Editor.
-- This existing project uses public.profiles(role='admin') for administrator access.
CREATE OR REPLACE FUNCTION public.is_ncs_admin()
RETURNS BOOLEAN
LANGUAGE SQL
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.profiles
    WHERE id = (SELECT auth.uid()) AND role = 'admin'
  );
$$;
REVOKE ALL ON FUNCTION public.is_ncs_admin() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_ncs_admin() TO anon, authenticated;

CREATE TABLE IF NOT EXISTS public.offers (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 product_id UUID NULL REFERENCES public.products(id) ON DELETE SET NULL,
 item_name TEXT NOT NULL, description TEXT, image_url TEXT,
 discount_percent INTEGER NOT NULL CHECK (discount_percent BETWEEN 1 AND 90),
 is_active BOOLEAN NOT NULL DEFAULT TRUE, starts_at TIMESTAMPTZ NULL, ends_at TIMESTAMPTZ NULL,
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(), updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
ALTER TABLE public.offers ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Public read active offers" ON public.offers;
CREATE POLICY "Public read active offers" ON public.offers FOR SELECT TO anon, authenticated USING (is_active=TRUE AND (starts_at IS NULL OR starts_at<=NOW()) AND (ends_at IS NULL OR ends_at>=NOW()));
DROP POLICY IF EXISTS "Admins manage offers" ON public.offers;
CREATE POLICY "Admins manage offers" ON public.offers FOR ALL TO authenticated USING (public.is_ncs_admin()) WITH CHECK (public.is_ncs_admin());
CREATE INDEX IF NOT EXISTS offers_active_idx ON public.offers(is_active,created_at DESC);
CREATE INDEX IF NOT EXISTS offers_product_id_idx ON public.offers(product_id);
INSERT INTO storage.buckets(id,name,public,file_size_limit,allowed_mime_types) VALUES ('product-images','product-images',TRUE,7340032,ARRAY['image/jpeg','image/png','image/webp']) ON CONFLICT(id) DO NOTHING;
DROP POLICY IF EXISTS "Public can view product images" ON storage.objects;
CREATE POLICY "Public can view product images" ON storage.objects FOR SELECT TO anon,authenticated USING(bucket_id='product-images');
DROP POLICY IF EXISTS "Admins upload product images" ON storage.objects;
CREATE POLICY "Admins upload product images" ON storage.objects FOR INSERT TO authenticated WITH CHECK(bucket_id='product-images' AND public.is_ncs_admin());
DROP POLICY IF EXISTS "Admins update product images" ON storage.objects;
CREATE POLICY "Admins update product images" ON storage.objects FOR UPDATE TO authenticated USING(bucket_id='product-images' AND public.is_ncs_admin()) WITH CHECK(bucket_id='product-images' AND public.is_ncs_admin());
DROP POLICY IF EXISTS "Admins delete product images" ON storage.objects;
CREATE POLICY "Admins delete product images" ON storage.objects FOR DELETE TO authenticated USING(bucket_id='product-images' AND public.is_ncs_admin());

-- Product grouping support for the upgraded catalogue
ALTER TABLE public.products ADD COLUMN IF NOT EXISTS subcategory TEXT;
ALTER TABLE public.categories ADD COLUMN IF NOT EXISTS image_url TEXT;
