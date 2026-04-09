import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../models/product.dart';
import '../data/dummy_data.dart';
import '../widgets/product_card.dart';
import '../widgets/category_widget.dart';

class ProductListScreen extends StatefulWidget {
  final Cart cart;
  final VoidCallback onCartUpdated;

  const ProductListScreen({
    super.key,
    required this.cart,
    required this.onCartUpdated,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String _selectedCategory = 'All';

  List<Product> get _filtered {
    if (_selectedCategory == 'All') return dummyProducts;
    return dummyProducts
        .where((p) => p.category == _selectedCategory)
        .toList();
  }

  void _refresh() {
    setState(() {});
    widget.onCartUpdated();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'All Products',
          style: TextStyle(
              fontWeight: FontWeight.bold, color: Color(0xFF5A2D3A)),
        ),
        leading: const BackButton(color: Color(0xFF5A2D3A)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category filter
          const Padding(
            padding: EdgeInsets.only(left: 16, top: 8, bottom: 4),
            child: Text(
              'Filter by Category',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF8C6570),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (_, i) => CategoryWidget(
                label: categories[i],
                isSelected: _selectedCategory == categories[i],
                onTap: () =>
                    setState(() => _selectedCategory = categories[i]),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Count info
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              '${_filtered.length} product${_filtered.length == 1 ? '' : 's'} found',
              style: const TextStyle(
                  fontSize: 13, color: Color(0xFF8C6570)),
            ),
          ),

          // Product grid
          Expanded(
            child: _filtered.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off,
                            size: 60, color: Color(0xFFEC4884)),
                        SizedBox(height: 12),
                        Text(
                          'No products found',
                          style: TextStyle(
                              color: Color(0xFF8C6570), fontSize: 16),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: _filtered.length,
                    itemBuilder: (_, i) => ProductCard(
                      product: _filtered[i],
                      cart: widget.cart,
                      onCartUpdated: _refresh,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
