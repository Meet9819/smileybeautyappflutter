import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import '../models/cart.dart';
import '../models/product.dart';
import '../data/dummy_data.dart';
import '../widgets/product_card.dart';
import '../widgets/category_widget.dart';
import '../screens/product_list_screen.dart';
import '../screens/cart_screen.dart';

class HomeScreen extends StatefulWidget {
  final Cart cart;
  final VoidCallback onCartUpdated;

  const HomeScreen({
    super.key,
    required this.cart,
    required this.onCartUpdated,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentBanner = 0;
  String _selectedCategory = 'All';
  final PageController _bannerController = PageController();
  Timer? _bannerTimer;

  static const Color _pink = Color(0xFFEC4884);
  static const Color _darkWine = Color(0xFF3D0C1F);
  static const Color _softBg = Color(0xFFFFF5F9);

  final List<Map<String, dynamic>> _banners = [
    {
      'tag': '25% OFF',
      'title': 'Night Whitening Cream',
      'subtitle': 'Wake up to brighter, fairer skin every morning',
      'image': 'https://wsrv.nl/?url=smileybeauty.in/images/products/525482.png',
      'gradient': [Color(0xFFEC4884), Color(0xFF6A0536)],
    },
    {
      'tag': 'BESTSELLER',
      'title': 'Brightening Face Serum',
      'subtitle': 'Vitamin C + Hyaluronic Acid for instant glow',
      'image': 'https://wsrv.nl/?url=smileybeauty.in/images/products/596679.png',
      'gradient': [Color(0xFF7B2FF7), Color(0xFFEC4884)],
    },
    {
      'tag': '35% OFF',
      'title': 'Skin Whitening Day Cream',
      'subtitle': 'Your daily glow booster in a jar',
      'image': 'https://wsrv.nl/?url=smileybeauty.in/images/products/544559.png',
      'gradient': [Color(0xFFFF416C), Color(0xFFEC4884)],
    },
    {
      'tag': '30% OFF',
      'title': 'Body Whitening Oil',
      'subtitle': 'Even tone from head to toe, naturally',
      'image': 'https://wsrv.nl/?url=smileybeauty.in/images/products/560221.jpeg',
      'gradient': [Color(0xFFEC4884), Color(0xFFFF8C42)],
    },
    {
      'tag': 'NEW LAUNCH',
      'title': 'Skin Whitening Drink',
      'subtitle': 'Glutathione + Collagen — glow from within',
      'image': 'https://wsrv.nl/?url=smileybeauty.in/images/products/599200.jpg',
      'gradient': [Color(0xFF1D8FEC), Color(0xFF6A0536)],
    },
  ];

  final List<Map<String, dynamic>> _quickCategories = [
    {'icon': '✨', 'label': 'Creams'},
    {'icon': '🧴', 'label': 'Face Wash'},
    {'icon': '❄️', 'label': 'Cold Creams'},
    {'icon': '💧', 'label': 'Oils'},
    {'icon': '💎', 'label': 'Serum'},
    {'icon': '🧼', 'label': 'Soap'},
    {'icon': '💊', 'label': 'Supplements'},
  ];

  @override
  void initState() {
    super.initState();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_bannerController.hasClients) {
        final next = (_currentBanner + 1) % _banners.length;
        _bannerController.animateToPage(next,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut);
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  List<Product> get _filteredProducts {
    if (_selectedCategory == 'All') return dummyProducts;
    return dummyProducts.where((p) => p.category == _selectedCategory).toList();
  }

  void _refresh() {
    setState(() {});
    widget.onCartUpdated();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _softBg,
      body: CustomScrollView(
        slivers: [
          // ── Premium AppBar ──
          SliverAppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            pinned: true,
            toolbarHeight: 62,
            title: Image.network(
              'https://wsrv.nl/?url=smileybeauty.in/assets/img/logo.png',
              height: 36,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: '🌸 ',
                      style: TextStyle(fontSize: 18),
                    ),
                    TextSpan(
                      text: 'Smiley ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: _pink,
                        fontFamily: 'Georgia',
                      ),
                    ),
                    TextSpan(
                      text: 'Beauty',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: _darkWine,
                        fontFamily: 'Georgia',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            centerTitle: true,
            actions: [
              Stack(
                children: [
                  IconButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CartScreen(
                            cart: widget.cart, onCartUpdated: _refresh),
                      ),
                    ),
                    icon: const Icon(Icons.shopping_bag_outlined,
                        color: _darkWine, size: 26),
                  ),
                  if (widget.cart.itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        width: 17,
                        height: 17,
                        decoration: const BoxDecoration(
                            color: _pink, shape: BoxShape.circle),
                        child: Center(
                          child: Text(
                            '${widget.cart.itemCount}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 4),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(56),
              child: Padding(
                padding:
                    const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Search skincare, serums, creams...',
                      hintStyle: TextStyle(
                          color: Color(0xFFB0849A), fontSize: 13),
                      border: InputBorder.none,
                      prefixIcon:
                          Icon(Icons.search, color: _pink, size: 20),
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // ── Banner Slider ──
                SizedBox(
                  height: 210,
                  child: PageView.builder(
                    controller: _bannerController,
                    onPageChanged: (i) =>
                        setState(() => _currentBanner = i),
                    itemCount: _banners.length,
                    itemBuilder: (_, i) => Padding(
                      padding: EdgeInsets.only(
                        left: i == 0 ? 16 : 8,
                        right: i == _banners.length - 1 ? 16 : 8,
                      ),
                      child: _BannerCard(banner: _banners[i], onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductListScreen(
                                cart: widget.cart,
                                onCartUpdated: _refresh),
                          ),
                        );
                      }),
                    ),
                  ),
                ),

                // Dot indicators
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _banners.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: _currentBanner == i ? 22 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: _currentBanner == i
                            ? _pink
                            : _pink.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),

                // ── Quick Category Icons ──
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Categories',
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: _darkWine)),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 82,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    scrollDirection: Axis.horizontal,
                    itemCount: _quickCategories.length,
                    itemBuilder: (_, i) {
                      final cat = _quickCategories[i];
                      final isSelected =
                          _selectedCategory == cat['label'];
                      return GestureDetector(
                        onTap: () => setState(
                            () => _selectedCategory = cat['label']),
                        child: Container(
                          width: 68,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? _pink
                                      : Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: _pink.withOpacity(
                                          isSelected ? 0.4 : 0.1),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    )
                                  ],
                                ),
                                child: Center(
                                  child: Text(cat['icon'],
                                      style:
                                          const TextStyle(fontSize: 22)),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                cat['label'],
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSelected ? _pink : _darkWine,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // "All" toggle row
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 8,
                    children: ['All', ...categories.skip(1)].map((cat) {
                      final sel = _selectedCategory == cat;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _selectedCategory = cat),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: sel ? _pink : Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border:
                                Border.all(color: _pink.withOpacity(0.4)),
                            boxShadow: sel
                                ? [
                                    BoxShadow(
                                      color: _pink.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    )
                                  ]
                                : [],
                          ),
                          child: Text(
                            cat,
                            style: TextStyle(
                              color: sel ? Colors.white : _pink,
                              fontSize: 12,
                              fontWeight: sel
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // ── Featured Products ──
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Featured Products',
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: _darkWine)),
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductListScreen(
                                cart: widget.cart,
                                onCartUpdated: _refresh),
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: _pink.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text('See All →',
                              style: TextStyle(
                                  color: _pink,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Product grid
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (_, i) => ProductCard(
                      product: _filteredProducts[i],
                      cart: widget.cart,
                      onCartUpdated: _refresh,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ── Bottom Promo Strip ──
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEC4884), Color(0xFF6A0536)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: _pink.withOpacity(0.4),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text('🌿 100% Natural',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Natural Beauty\nfor Everyone',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 14),
                              GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProductListScreen(
                                        cart: widget.cart,
                                        onCartUpdated: _refresh),
                                  ),
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: const Text('Shop Now →',
                                      style: TextStyle(
                                        color: _pink,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      )),
                                ),
                              ),
                            ],
                          ),
                        ),
                        CachedNetworkImage(
                          imageUrl:
                              'https://wsrv.nl/?url=smileybeauty.in/images/products/596679.png',
                          height: 110,
                          width: 100,
                          fit: BoxFit.contain,
                          placeholder: (_, __) => const SizedBox(),
                          errorWidget: (_, __, ___) => const SizedBox(),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Premium Banner Card ──
class _BannerCard extends StatelessWidget {
  final Map<String, dynamic> banner;
  final VoidCallback onTap;

  const _BannerCard({required this.banner, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final List<Color> gradient = banner['gradient'] as List<Color>;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: gradient[0].withOpacity(0.45),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Decorative bubbles
            Positioned(
              right: -15,
              top: -15,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.08),
                ),
              ),
            ),
            Positioned(
              right: 60,
              bottom: -25,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.06),
                ),
              ),
            ),
            Positioned(
              left: -10,
              bottom: -20,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 10, 18),
              child: Row(
                children: [
                  // Left content
                  Expanded(
                    flex: 55,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Tag
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.22),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3)),
                          ),
                          child: Text(
                            banner['tag'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Title
                        Text(
                          banner['title'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 5),

                        // Subtitle
                        Text(
                          banner['subtitle'] as String,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.82),
                            fontSize: 11,
                            height: 1.4,
                          ),
                          maxLines: 2,
                        ),
                        const SizedBox(height: 14),

                        // CTA
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Shop Now',
                                style: TextStyle(
                                  color: gradient[0],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(Icons.arrow_forward,
                                  color: gradient[0], size: 13),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Right: product image
                  Expanded(
                    flex: 45,
                    child: CachedNetworkImage(
                      imageUrl: banner['image'] as String,
                      height: 155,
                      fit: BoxFit.contain,
                      placeholder: (_, __) => Container(
                        height: 155,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      errorWidget: (_, __, ___) => const Icon(
                          Icons.spa_outlined,
                          color: Colors.white38,
                          size: 70),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}