-- Northern CS Ltd professional catalogue upgrade
ALTER TABLE public.products ADD COLUMN IF NOT EXISTS subcategory TEXT;
ALTER TABLE public.categories ADD COLUMN IF NOT EXISTS image_url TEXT;

INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Drinks', 'drinks', 'Refreshing canned and bottled drinks for foodservice.', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', 1, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Packaging', 'packaging', 'Takeaway containers, foil trays, cups and lids.', 'https://images.unsplash.com/photo-1605600659873-d808a13e4d9a?w=900&q=85', 2, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Bakery', 'bakery', 'Bakery essentials for catering and takeaway businesses.', 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=900&q=85', 3, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Burgers', 'burgers', 'Burger products and menu essentials.', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=900&q=85', 4, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Doners & Kebabs', 'doners-kebabs', 'Doner, kebab and takeaway menu products.', 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?w=900&q=85', 5, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Cooking Ingredients', 'cooking-ingredients', 'Essential ingredients, seasonings and kitchen staples.', 'https://images.unsplash.com/photo-1505576399273-565b52d4ac71?w=900&q=85', 6, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Desserts', 'desserts', 'Dessert products and sweet treats.', 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=900&q=85', 7, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Fish & Seafood', 'fish-seafood', 'Frozen and chilled fish and seafood selections.', 'https://images.unsplash.com/photo-1510130387422-82bed34b37e9?w=900&q=85', 8, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Vegetables', 'vegetables', 'Fresh vegetable essentials.', 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=900&q=85', 9, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Chips', 'chips', 'Chips, fries and potato products.', 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=900&q=85', 10, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Rice', 'rice', 'Rice and grain essentials.', 'https://images.unsplash.com/photo-1516684732162-798a0062be99?w=900&q=85', 11, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Appetisers', 'appetisers', 'Appetisers and side dishes for foodservice.', 'https://images.unsplash.com/photo-1541014741259-de529411b96a?w=900&q=85', 12, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Cleaning Products', 'cleaning-products', 'Cleaning products and workplace essentials.', 'https://images.unsplash.com/photo-1585421514738-01798e348b17?w=900&q=85', 13, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Flours', 'flours', 'Flours, breading and coating products.', 'https://images.unsplash.com/photo-1627485937980-221c88ac04f9?w=900&q=85', 14, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Sauces', 'sauces', 'Sauces, dips and condiments.', 'https://images.unsplash.com/photo-1472476443507-c7a5948772fc?w=900&q=85', 15, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Frozen', 'frozen', 'Frozen food products for commercial kitchens.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=900&q=85', 16, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;
INSERT INTO public.categories (name, slug, description, image_url, sort_order, is_active) VALUES ('Chilled', 'chilled', 'Chilled cheese, yoghurt, cream and dairy products.', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', 17, TRUE) ON CONFLICT (slug) DO UPDATE SET description=EXCLUDED.description, image_url=EXCLUDED.image_url, is_active=TRUE;

INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'coke cans', 'drinks-core-range-coke-cans', c.id, 'Core Range', 'coke cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'diet coke cans', 'drinks-core-range-diet-coke-cans', c.id, 'Core Range', 'diet coke cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'fanta orange cans', 'drinks-core-range-fanta-orange-cans', c.id, 'Core Range', 'fanta orange cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'Dr pepper cans', 'drinks-core-range-dr-pepper-cans', c.id, 'Core Range', 'Dr pepper cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'rubicons cans (mango ,passions ,guava)', 'drinks-core-range-rubicons-cans-mango-passions-guava', c.id, 'Core Range', 'rubicons cans (mango ,passions ,guava)', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'irn bru cans', 'drinks-core-range-irn-bru-cans', c.id, 'Core Range', 'irn bru cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'water', 'drinks-core-range-water', c.id, 'Core Range', 'water', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'coke bottles 1.5L', 'drinks-core-range-coke-bottles-1-5l', c.id, 'Core Range', 'coke bottles 1.5L', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'deit coke bottles 1.5L', 'drinks-core-range-deit-coke-bottles-1-5l', c.id, 'Core Range', 'deit coke bottles 1.5L', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'vimto cans', 'drinks-core-range-vimto-cans', c.id, 'Core Range', 'vimto cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'rio cans', 'drinks-core-range-rio-cans', c.id, 'Core Range', 'rio cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'Fruit shoots (orange, black curent)', 'drinks-core-range-fruit-shoots-orange-black-curent', c.id, 'Core Range', 'Fruit shoots (orange, black curent)', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'pepsi cans', 'drinks-britvic-pepsi-cans', c.id, 'Britvic', 'pepsi cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT '7up cans', 'drinks-britvic-7up-cans', c.id, 'Britvic', '7up cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'deit pepsi cans', 'drinks-britvic-deit-pepsi-cans', c.id, 'Britvic', 'deit pepsi cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'tango cans', 'drinks-britvic-tango-cans', c.id, 'Britvic', 'tango cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'pepsi bottle 1.5L', 'drinks-britvic-pepsi-bottle-1-5l', c.id, 'Britvic', 'pepsi bottle 1.5L', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'pepsi max  cans', 'drinks-britvic-pepsi-max-cans', c.id, 'Britvic', 'pepsi max  cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice cola classic cans', 'drinks-ice-drinks-ice-cola-classic-cans', c.id, 'Ice Drinks', 'ice cola classic cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice cola (blue edition) cans', 'drinks-ice-drinks-ice-cola-blue-edition-cans', c.id, 'Ice Drinks', 'ice cola (blue edition) cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice lemon cans', 'drinks-ice-drinks-ice-lemon-cans', c.id, 'Ice Drinks', 'ice lemon cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice orange cans', 'drinks-ice-drinks-ice-orange-cans', c.id, 'Ice Drinks', 'ice orange cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice mango cans', 'drinks-ice-drinks-ice-mango-cans', c.id, 'Ice Drinks', 'ice mango cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice pro X cans', 'drinks-ice-drinks-ice-pro-x-cans', c.id, 'Ice Drinks', 'ice pro X cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice blu cans', 'drinks-ice-drinks-ice-blu-cans', c.id, 'Ice Drinks', 'ice blu cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice tropical cans', 'drinks-ice-drinks-ice-tropical-cans', c.id, 'Ice Drinks', 'ice tropical cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice mojito cans', 'drinks-ice-drinks-ice-mojito-cans', c.id, 'Ice Drinks', 'ice mojito cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice pink mojito cans', 'drinks-ice-drinks-ice-pink-mojito-cans', c.id, 'Ice Drinks', 'ice pink mojito cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice guava cans', 'drinks-ice-drinks-ice-guava-cans', c.id, 'Ice Drinks', 'ice guava cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice electric  citrus cans', 'drinks-ice-drinks-ice-electric-citrus-cans', c.id, 'Ice Drinks', 'ice electric  citrus cans', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice strawberry can', 'drinks-ice-drinks-ice-strawberry-can', c.id, 'Ice Drinks', 'ice strawberry can', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'ice bottles  cola , orange , lemon , mango,pro X, blu   1.5L', 'drinks-ice-drinks-ice-bottles-cola-orange-lemon-mango-pro-x-blu-1-5l', c.id, 'Ice Drinks', 'ice bottles  cola , orange , lemon , mango,pro X, blu   1.5L', 'https://images.unsplash.com/photo-1532634896-26909d0d4b1b?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='drinks'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'No 2 Foil Containers', 'packaging-containers-cups-lids-no-2-foil-containers', c.id, 'Containers, Cups & Lids', 'No 2 Foil Containers', 'https://images.unsplash.com/photo-1605600659873-d808a13e4d9a?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='packaging'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'No 6a foil Containers', 'packaging-containers-cups-lids-no-6a-foil-containers', c.id, 'Containers, Cups & Lids', 'No 6a foil Containers', 'https://images.unsplash.com/photo-1605600659873-d808a13e4d9a?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='packaging'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'No 1 Foil containers & lids', 'packaging-containers-cups-lids-no-1-foil-containers-lids', c.id, 'Containers, Cups & Lids', 'No 1 Foil containers & lids', 'https://images.unsplash.com/photo-1605600659873-d808a13e4d9a?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='packaging'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT '9 x 9 foil containers & lids', 'packaging-containers-cups-lids-9-x-9-foil-containers-lids', c.id, 'Containers, Cups & Lids', '9 x 9 foil containers & lids', 'https://images.unsplash.com/photo-1605600659873-d808a13e4d9a?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='packaging'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'No 2 & No 6a Heavy lids', 'packaging-containers-cups-lids-no-2-no-6a-heavy-lids', c.id, 'Containers, Cups & Lids', 'No 2 & No 6a Heavy lids', 'https://images.unsplash.com/photo-1605600659873-d808a13e4d9a?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='packaging'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT '12oz/8oz coffee lids', 'packaging-containers-cups-lids-12oz-8oz-coffee-lids', c.id, 'Containers, Cups & Lids', '12oz/8oz coffee lids', 'https://images.unsplash.com/photo-1605600659873-d808a13e4d9a?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='packaging'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT '12oz/8oz ripple coffee cups', 'packaging-containers-cups-lids-12oz-8oz-ripple-coffee-cups', c.id, 'Containers, Cups & Lids', '12oz/8oz ripple coffee cups', 'https://images.unsplash.com/photo-1605600659873-d808a13e4d9a?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='packaging'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'perfect cheese', 'chilled-cheese-perfect-cheese', c.id, 'Cheese', 'perfect cheese', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'elite cheese', 'chilled-cheese-elite-cheese', c.id, 'Cheese', 'elite cheese', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'cheddar cheese ( single packet )', 'chilled-cheese-cheddar-cheese-single-packet', c.id, 'Cheese', 'cheddar cheese ( single packet )', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'cheese slice', 'chilled-cheese-cheese-slice', c.id, 'Cheese', 'cheese slice', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'suprimo cheese', 'chilled-cheese-suprimo-cheese', c.id, 'Cheese', 'suprimo cheese', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'henna yougrut 5kg,10kg', 'chilled-dairy-henna-yougrut-5kg-10kg', c.id, 'Dairy', 'henna yougrut 5kg,10kg', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'pakeeza yougrut gallen 5kg', 'chilled-dairy-pakeeza-yougrut-gallen-5kg', c.id, 'Dairy', 'pakeeza yougrut gallen 5kg', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'cheese sauce', 'chilled-dairy-cheese-sauce', c.id, 'Dairy', 'cheese sauce', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'kerrymaid single cream', 'chilled-dairy-kerrymaid-single-cream', c.id, 'Dairy', 'kerrymaid single cream', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);
INSERT INTO public.products (name, slug, category_id, subcategory, description, image_url, is_published)
SELECT 'lancashire farm single cream', 'chilled-dairy-lancashire-farm-single-cream', c.id, 'Dairy', 'lancashire farm single cream', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&q=85', TRUE
FROM public.categories c WHERE c.slug='chilled'
ON CONFLICT (slug) DO UPDATE SET subcategory=EXCLUDED.subcategory, image_url=COALESCE(public.products.image_url, EXCLUDED.image_url);