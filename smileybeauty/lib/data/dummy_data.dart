import '../models/product.dart';

final List<String> bannerImages = [
  'https://wsrv.nl/?url=smileybeauty.in/images/products/525482.png',
  'https://wsrv.nl/?url=smileybeauty.in/images/products/544559.png',
  'https://wsrv.nl/?url=smileybeauty.in/images/products/596679.png',
  'https://wsrv.nl/?url=smileybeauty.in/images/products/560221.jpeg',
];

final List<String> categories = [
  'All',
  'Creams',
  'Face Wash',
  'Cold Creams',
  'Oils',
  'Serum',
  'Shampoo',
  'Lotion',
  'Soap',
  'Enhance',
  'Cosmetic',
  'Supplements',
];

final List<Product> dummyProducts = [
  Product(
    id: '3026',
    name: 'Advance Skin Whitening Night Cream (Green)',
    category: 'Creams',
    price: 2499,
    originalPrice: 2999,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/525482.png',
    description:
        'Advanced night cream that works while you sleep to deeply whiten, brighten, and rejuvenate your skin. Enriched with powerful whitening agents for a visibly fairer complexion.',
  ),
  Product(
    id: '1001',
    name: 'Advance Skin Whitening Night Cream (Pink)',
    category: 'Creams',
    price: 2299,
    originalPrice: 2999,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/525482.png',
    description:
        'Premium pink-formula night cream with advanced whitening technology. Reduces dark spots, evens skin tone, and leaves skin soft and radiant by morning.',
  ),
  Product(
    id: '1009',
    name: 'Aloe Vera Day Cold Cream',
    category: 'Cold Creams',
    price: 450,
    originalPrice: 629,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/1.png',
    description:
        'Soothing aloe vera cold cream that calms irritated skin, reduces redness, and provides intense hydration. Perfect for sensitive skin types.',
  ),
  Product(
    id: '1010',
    name: 'Almond Day Cold Cream',
    category: 'Cold Creams',
    price: 430,
    originalPrice: 590,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/555299.png',
    description:
        'Rich almond-infused cold cream that deeply moisturizes and nourishes dry skin. Provides long-lasting hydration and a soft, supple feel all day.',
  ),
  Product(
    id: '1012',
    name: 'Body Whitening Oil',
    category: 'Oils',
    price: 1959,
    originalPrice: 2799,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/560221.jpeg',
    description:
        'Luxurious body whitening oil that lightens skin tone, reduces dark patches, and deeply moisturizes. Absorbs quickly leaving skin glowing and even-toned.',
  ),
  Product(
    id: '1006',
    name: 'Aloe Vera Face Wash',
    category: 'Face Wash',
    price: 329,
    originalPrice: 389,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/879479.png',
    description:
        'Gentle aloe vera face wash that cleanses deep pores while keeping skin hydrated. Removes dirt, oil, and impurities without stripping natural moisture.',
  ),
  Product(
    id: '1013',
    name: 'Brightening Face Serum',
    category: 'Serum',
    price: 1199,
    originalPrice: 1599,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/596679.png',
    description:
        'Advanced brightening serum with Vitamin C and hyaluronic acid. Targets dark spots, boosts radiance, and gives visibly younger-looking skin in weeks.',
  ),
  Product(
    id: '1007',
    name: 'Cold Cream Combo – Almond, Mixed Fruit & Aloe Vera',
    category: 'Cold Creams',
    price: 1229,
    originalPrice: 1229,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/648475.png',
    description:
        'Value combo pack featuring all three bestselling cold creams — Almond, Mixed Fruit, and Aloe Vera. Perfect for trying all variants or gifting.',
  ),
  Product(
    id: '1018',
    name: 'Enhance-Pro Capsules',
    category: 'Enhance',
    price: 1330,
    originalPrice: 1899,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/534407.png',
    description:
        'Herbal wellness capsules combining traditional ayurvedic herbs with modern nutrition science. Supports vitality, stamina, and overall well-being naturally.',
  ),
  Product(
    id: '1017',
    name: 'Enhance-Pro Oil',
    category: 'Enhance',
    price: 550,
    originalPrice: 789,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/165720.png',
    description:
        'Natural herbal enhancement oil with a powerful blend of botanical extracts. Promotes circulation, strengthens tissue, and supports natural wellness.',
  ),
  Product(
    id: '1016',
    name: 'Glutathione Whitening Soap',
    category: 'Soap',
    price: 329,
    originalPrice: 439,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/924161.png',
    description:
        'Premium glutathione soap that whitens skin, removes tan, and fights free radicals. Daily use gives a radiant, even-toned, and youthful complexion.',
  ),
  Product(
    id: '1014',
    name: 'Herbal Anti-Dandruff Shampoo',
    category: 'Shampoo',
    price: 349,
    originalPrice: 399,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/210780.jpg',
    description:
        'Natural herbal shampoo with Shikakai and Amla extracts that eliminates dandruff, cleanses scalp, and leaves hair soft, strong, and manageable.',
  ),
  Product(
    id: '1011',
    name: 'Herbal Hair Oil',
    category: 'Oils',
    price: 999,
    originalPrice: 1299,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/314810.png',
    description:
        'Potent herbal hair oil blend that strengthens roots, reduces hair fall, and promotes healthy hair growth. Nourishes scalp and adds natural shine.',
  ),
  Product(
    id: '1008',
    name: 'Mixed Fruits Day Cold Cream',
    category: 'Cold Creams',
    price: 399,
    originalPrice: 529,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/609913.png',
    description:
        'Fruity cold cream packed with vitamins from mixed fruit extracts. Refreshes and brightens skin while delivering deep nourishment and hydration.',
  ),
  Product(
    id: '1005',
    name: 'Papaya Face Wash',
    category: 'Face Wash',
    price: 299,
    originalPrice: 369,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/968270.png',
    description:
        'Natural papaya enzyme face wash that gently exfoliates dead skin cells, brightens skin tone, and leaves your face feeling fresh and smooth.',
  ),
  Product(
    id: '1015',
    name: 'Skin Moisturizing Lotion',
    category: 'Lotion',
    price: 1199,
    originalPrice: 1699,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/9153.png',
    description:
        'Lightweight body lotion that delivers 24-hour hydration, softens rough skin, and leaves a silky smooth finish. Enriched with natural moisturizing agents.',
  ),
  Product(
    id: '1002',
    name: 'Skin Whitening Day Cream (Pink)',
    category: 'Creams',
    price: 1299,
    originalPrice: 1999,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/544559.png',
    description:
        'Lightweight day cream that brightens skin tone throughout the day. Non-greasy formula with natural whitening extracts for a healthy glow.',
  ),
  Product(
    id: '1004',
    name: 'Skin Whitening Day Cream (White)',
    category: 'Creams',
    price: 1299,
    originalPrice: 1999,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/923969.png',
    description:
        'Classic white formula day cream with powerful skin-lightening ingredients. Reduces pigmentation and delivers a flawless fair complexion.',
  ),
  Product(
    id: '1003',
    name: 'Skin Whitening Day Cream (Yellow)',
    category: 'Creams',
    price: 1299,
    originalPrice: 1999,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/542366.png',
    description:
        'Yellow-formula day cream enriched with turmeric and saffron extracts. Brightens complexion, reduces blemishes, and gives a natural golden glow.',
  ),
  Product(
    id: '3023',
    name: 'Skin Whitening Drink',
    category: 'Supplements',
    price: 2229,
    originalPrice: 2599,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/599200.jpg',
    description:
        'Ingestible skin whitening supplement drink rich in glutathione, Vitamin C, and collagen boosters. Brightens skin from within for a natural healthy glow.',
  ),
  Product(
    id: '3024',
    name: 'Sun Screen SPF 50',
    category: 'Cosmetic',
    price: 639,
    originalPrice: 789,
    image: 'https://wsrv.nl/?url=smileybeauty.in/images/products/22907.jpeg',
    description:
        'Broad-spectrum SPF 50 PA+++ sunscreen that protects against UVA and UVB rays. Lightweight, non-sticky formula ideal for daily use under makeup.',
  ),
];