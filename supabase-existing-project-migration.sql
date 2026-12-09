```sql
-- ============================================================
-- NORTHERN CS LTD
-- EXISTING SUPABASE PROJECT COMPATIBILITY MIGRATION
-- ============================================================
-- IMPORTANT:
-- This migration is for the EXISTING project.
-- It preserves existing categories and products.
-- It uses public.profiles and public.is_admin().
-- Do not run the original supabase.sql again.
-- ============================================================


-- 1. PRODUCT TABLE UPDATES
-- ============================================================

ALTER TABLE public.products
ADD COLUMN IF NOT EXISTS pack_size TEXT;

ALTER TABLE public.products
ADD COLUMN IF NOT EXISTS is_published BOOLEAN NOT NULL DEFAULT TRUE;


-- 2. ENQUIRY TABLE UPDATES
-- ============================================================

ALTER TABLE public.enquiries
ADD COLUMN IF NOT EXISTS name TEXT;

-- Preserve customer names from the old column if it exists.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = 'public'
          AND table_name = 'enquiries'
          AND column_name = 'customer_name'
    ) THEN
        UPDATE public.enquiries
        SET name = customer_name
        WHERE name IS NULL;
    END IF;
END $$;

UPDATE public.enquiries
SET name = 'Website visitor'
WHERE name IS NULL;

ALTER TABLE public.enquiries
ALTER COLUMN name SET NOT NULL;

ALTER TABLE public.enquiries
ALTER COLUMN status SET DEFAULT 'new';


-- 3. CREATE WEBSITE SETTINGS TABLE
-- ============================================================

CREATE TABLE IF NOT EXISTS public.site_settings (
    id INTEGER PRIMARY KEY DEFAULT 1 CHECK (id = 1),

    company_name TEXT DEFAULT 'Northern CS Ltd',

    phone_primary TEXT DEFAULT '01924 456200',

    phone_secondary TEXT DEFAULT '07989 300996',

    contact_names TEXT DEFAULT E'Yasin\nYunus',

    address TEXT DEFAULT E'Unit 28 b, Wharf Street\nDewsbury, WF12 9AU',

    hero_title TEXT DEFAULT 'Everything your business needs.',

    hero_text TEXT DEFAULT
    'Quality catering supplies, food essentials and packaging — brought together by a team that understands your business.',

    about_text TEXT DEFAULT
    'Northern CS Ltd supplies catering businesses with a wide selection of food products and essential supplies.',

    hero_image_url TEXT,

    about_image_url TEXT,

    logo_url TEXT,

    brand_primary TEXT DEFAULT '#0b0d11',

    brand_accent TEXT DEFAULT '#d7a83c',

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);


-- 4. CREATE FAQ TABLE
-- ============================================================

CREATE TABLE IF NOT EXISTS public.faqs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    question TEXT NOT NULL,

    answer TEXT NOT NULL,

    keywords TEXT,

    sort_order INTEGER NOT NULL DEFAULT 0,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);


-- 5. ADMIN FUNCTION
-- ============================================================
-- Uses the existing profiles table.
-- Admin accounts must have role = 'admin'.

CREATE OR REPLACE FUNCTION public.is_ncs_admin()
RETURNS BOOLEAN
LANGUAGE SQL
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM public.profiles
        WHERE id = (SELECT auth.uid())
          AND role = 'admin'
    );
$$;

REVOKE ALL ON FUNCTION public.is_ncs_admin() FROM PUBLIC;

GRANT EXECUTE ON FUNCTION public.is_ncs_admin()
TO anon, authenticated;


-- 6. ENABLE ROW LEVEL SECURITY
-- ============================================================

ALTER TABLE public.site_settings ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.faqs ENABLE ROW LEVEL SECURITY;


-- 7. SITE SETTINGS POLICIES
-- ============================================================

DROP POLICY IF EXISTS
"Public read site settings"
ON public.site_settings;

CREATE POLICY "Public read site settings"
ON public.site_settings
FOR SELECT
TO anon, authenticated
USING (TRUE);


DROP POLICY IF EXISTS
"Admins manage site settings"
ON public.site_settings;

CREATE POLICY "Admins manage site settings"
ON public.site_settings
FOR ALL
TO authenticated
USING (public.is_ncs_admin())
WITH CHECK (public.is_ncs_admin());


-- 8. FAQ POLICIES
-- ============================================================

DROP POLICY IF EXISTS
"Public read active FAQs"
ON public.faqs;

CREATE POLICY "Public read active FAQs"
ON public.faqs
FOR SELECT
TO anon, authenticated
USING (
    is_active = TRUE
    OR public.is_ncs_admin()
);


DROP POLICY IF EXISTS
"Admins manage FAQs"
ON public.faqs;

CREATE POLICY "Admins manage FAQs"
ON public.faqs
FOR ALL
TO authenticated
USING (public.is_ncs_admin())
WITH CHECK (public.is_ncs_admin());


-- 9. PRODUCT POLICIES
-- ============================================================

DROP POLICY IF EXISTS
"Public view active products"
ON public.products;

DROP POLICY IF EXISTS
"Public read published products"
ON public.products;

CREATE POLICY "Public read published products"
ON public.products
FOR SELECT
TO anon, authenticated
USING (
    is_active = TRUE
    AND is_published = TRUE
);


-- 10. PROFILE POLICY
-- ============================================================

DROP POLICY IF EXISTS
"Users view own profile"
ON public.profiles;

CREATE POLICY "Users view own profile"
ON public.profiles
FOR SELECT
TO authenticated
USING (
    id = (SELECT auth.uid())
);


-- 11. ENQUIRY POLICIES
-- ============================================================

DROP POLICY IF EXISTS
"Customers submit enquiries"
ON public.enquiries;

CREATE POLICY "Customers submit enquiries"
ON public.enquiries
FOR INSERT
TO anon, authenticated
WITH CHECK (
    LENGTH(name) BETWEEN 1 AND 120
    AND LENGTH(phone) BETWEEN 5 AND 40
    AND LENGTH(message) BETWEEN 2 AND 3000
);


DROP POLICY IF EXISTS
"Admins manage enquiries"
ON public.enquiries;

CREATE POLICY "Admins manage enquiries"
ON public.enquiries
FOR ALL
TO authenticated
USING (public.is_admin())
WITH CHECK (public.is_admin());


-- 12. DATABASE PERMISSIONS
-- ============================================================

GRANT USAGE ON SCHEMA public
TO anon, authenticated;

-- Public catalogue reading.
GRANT SELECT ON public.categories
TO anon, authenticated;

GRANT SELECT ON public.products
TO anon, authenticated;

-- Public website content.
GRANT SELECT ON public.site_settings
TO anon, authenticated;

GRANT SELECT ON public.faqs
TO anon, authenticated;

-- Public enquiry submission.
GRANT INSERT ON public.enquiries
TO anon, authenticated;

-- Authenticated dashboard operations.
-- RLS policies continue to control which rows admins can manage.

GRANT SELECT, INSERT, UPDATE, DELETE
ON public.categories,
   public.products,
   public.site_settings,
   public.faqs,
   public.enquiries
TO authenticated;

GRANT SELECT ON public.profiles
TO authenticated;


-- 13. DEFAULT WEBSITE SETTINGS
-- ============================================================

INSERT INTO public.site_settings (id)
VALUES (1)
ON CONFLICT (id) DO NOTHING;


-- 14. DEFAULT CHATBOT FAQs
-- ============================================================

INSERT INTO public.faqs
(question, answer, keywords, sort_order)

SELECT
    v.question,
    v.answer,
    v.keywords,
    v.sort_order

FROM (
    VALUES

    (
        'How do I place an order?',
        'We do not accept online orders or payments on this website. Please call our team on 01924 456200 or 07989 300996 to discuss your order.',
        'order,buy,purchase,payment',
        1
    ),

    (
        'Where are you located?',
        'Northern CS Ltd is at Unit 28 b, Wharf Street, Dewsbury, WF12 9AU.',
        'address,location,visit,where',
        2
    ),

    (
        'How can I contact you?',
        'Call 01924 456200 or 07989 300996 and ask for Yasin or Yunus.',
        'phone,call,contact,number',
        3
    ),

    (
        'Do you show prices online?',
        'Product prices are not displayed on this website. Please call our team for product information and enquiries.',
        'price,cost,pricing',
        4
    ),

    (
        'What products do you supply?',
        'Our range includes flour, bakery, drinks, potato and chips, pizza boxes, packaging, oils, sauces, frozen products, doners and kebabs, burgers, chilled products, cheese, yoghurt, savouries, samosas and appetisers.',
        'products,range,categories,stock',
        5
    )

) AS v(question, answer, keywords, sort_order)

WHERE NOT EXISTS (
    SELECT 1
    FROM public.faqs existing
    WHERE LOWER(existing.question) = LOWER(v.question)
);


-- 15. PRODUCT IMAGE STORAGE BUCKET
-- ============================================================

INSERT INTO storage.buckets (
    id,
    name,
    public,
    file_size_limit,
    allowed_mime_types
)

VALUES (
    'product-images',
    'product-images',
    TRUE,
    7340032,
    ARRAY['image/jpeg', 'image/png', 'image/webp']
)

ON CONFLICT (id)
DO UPDATE SET
    public = TRUE,
    file_size_limit = 7340032,
    allowed_mime_types = ARRAY[
        'image/jpeg',
        'image/png',
        'image/webp'
    ];


-- ============================================================
-- MIGRATION COMPLETE
-- ============================================================
```