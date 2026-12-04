import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_theme.dart';

// Move data to static constants for better performance and to avoid initialization issues on web
class NinetyNineStoreData {
  static const List<Map<String, String>> categories = [
    {'name': 'Biryani', 'image': 'assets/images/food/biryani.jpg'},
    {'name': 'Burgers', 'image': 'assets/images/food/classic_burger.jpg'},
    {'name': 'Pizzas', 'image': 'assets/images/food/margherita_pizza.jpg'},
    {'name': 'Noodles', 'image': 'assets/images/food/noodles.jpg'},
    {'name': 'Desserts', 'image': 'assets/images/food/milkshake.jpg'},
    {'name': 'Coolers', 'image': 'assets/images/food/juice.jpg'},
    {'name': 'Starters', 'image': 'assets/images/food/starters.jpg'},
    {'name': 'Rolls', 'image': 'assets/images/food/chicken_wings.jpg'},
    {'name': 'Tacos', 'image': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=150'},
  ];

  static const List<Map<String, dynamic>> allItems = [
    {
      'name': 'Hyderabadi Mini Biryani',
      'image': 'assets/images/food/biryani.jpg',
      'rating': '4.8',
      'isVeg': false,
      'isBestseller': true,
      'description': 'A flavorful mini portion of authentic dum biryani.',
    },
    {
      'name': 'Paneer Tikka (3pcs)',
      'image': 'assets/images/food/paneer_tikka.jpg',
      'rating': '4.7',
      'isVeg': true,
      'isBestseller': true,
      'description': 'Succulent cottage cheese cubes marinated in spices.',
    },
    {
      'name': 'Classic Veg Slider',
      'image': 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=300',
      'rating': '4.5',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Petite burger with fresh veggies and herb mayo.',
    },
    {
      'name': 'Pepperoni Pizza Slice',
      'image': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=300',
      'rating': '4.6',
      'isVeg': false,
      'isBestseller': true,
      'description': 'Large cheesy slice topped with spicy pepperoni.',
    },
    {
      'name': 'Schezwan Noodles',
      'image': 'https://images.unsplash.com/photo-1526318896980-cf78c088247c?w=300',
      'rating': '4.3',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Spicy wok-tossed noodles with colorful peppers.',
    },
    {
      'name': 'Creamy Pasta Cup',
      'image': 'https://images.unsplash.com/photo-1473093226795-af9932fe5856?w=300',
      'rating': '4.4',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Mini Alfredo pasta with hints of garlic and basil.',
    },
    {
      'name': 'Molten Lava Cake',
      'image': 'https://images.unsplash.com/photo-1563729784474-d77dbb933a9e?w=300',
      'rating': '4.9',
      'isVeg': true,
      'isBestseller': true,
      'description': 'Warm chocolate cake with a gooey center.',
    },
    {
      'name': 'Chicken Popcorn (S)',
      'image': 'https://images.unsplash.com/photo-1562967914-608f82629710?w=300',
      'rating': '4.4',
      'isVeg': false,
      'isBestseller': false,
      'description': 'Crunchy, bite-sized fried chicken pieces.',
    },
    {
      'name': 'Garlic Breadsticks',
      'image': 'https://images.unsplash.com/photo-1619535860434-ba1d8fa12536?w=300',
      'rating': '4.2',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Freshly baked bread with butter and garlic herbing.',
    },
    {
      'name': 'Samosa Duo',
      'image': 'https://images.unsplash.com/photo-1601050690597-df056fb6d45e?w=300',
      'rating': '4.5',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Two crispy triangular pastries with spiced potato.',
    },
    {
      'name': 'Fruit Salad Cup',
      'image': 'https://images.unsplash.com/photo-1519996529931-28324d5a630e?w=300',
      'rating': '4.6',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Medley of fresh seasonal fruits in a handy cup.',
    },
    {
      'name': 'Chocolate Nut Shake',
      'image': 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=300',
      'rating': '4.8',
      'isVeg': true,
      'isBestseller': true,
      'description': 'Thick chocolate shake topped with roasted nuts.',
    },
    {
      'name': 'Chicken Spring Rolls',
      'image': 'https://images.unsplash.com/photo-1623653387945-2fd25214f8fc?w=300',
      'rating': '4.3',
      'isVeg': false,
      'isBestseller': false,
      'description': 'Golden fried rolls with tender spiced chicken.',
    },
    {
      'name': 'Veg Steamed Momos',
      'image': 'https://images.unsplash.com/photo-1625220194771-7ebdea0b70b9?w=300',
      'rating': '4.4',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Hand-crafted dumplings with savory veg filling.',
    },
    {
      'name': 'Classic French Fries',
      'image': 'https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?w=300',
      'rating': '4.5',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Crispy golden fries with a pinch of sea salt.',
    },
    {
      'name': 'Mini Fluffy Pancakes',
      'image': 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?w=300',
      'rating': '4.7',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Bite-sized pancakes served with honey syrup.',
    },
    {
      'name': 'Single Spicy Taco',
      'image': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=300',
      'rating': '4.3',
      'isVeg': false,
      'isBestseller': false,
      'description': 'Mexican corn tortilla with spicy meat and salsa.',
    },
    {
      'name': 'Gulab Jamun (2pcs)',
      'image': 'https://images.unsplash.com/photo-1589113155957-1934c9c10408?w=300',
      'rating': '4.9',
      'isVeg': true,
      'isBestseller': true,
      'description': 'Soft milk solids dumplings in sugar syrup.',
    },
    {
      'name': 'Crispy Onion Rings',
      'image': 'https://images.unsplash.com/photo-1639024471283-03518883512d?w=300',
      'rating': '4.2',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Classic battered and fried onion rings.',
    },
    {
      'name': 'Mango Lassi',
      'image': 'https://images.unsplash.com/photo-1534353436294-0dbd4bdac845?w=300',
      'rating': '4.6',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Traditional yogurt-based drink with fresh mango.',
    },
    {
      'name': 'Honey Chilli Potato',
      'image': 'https://images.unsplash.com/photo-1637806930600-37fa8892069d?w=300',
      'rating': '4.5',
      'isVeg': true,
      'isBestseller': true,
      'description': 'Crispy potato fingers tossed in sweet and spicy sauce.',
    },
    {
      'name': 'Chicken Tikka Wrap',
      'image': 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?w=300',
      'rating': '4.7',
      'isVeg': false,
      'isBestseller': true,
      'description': 'Juicy chicken tikka pieces wrapped in a soft tortilla.',
    },
    {
      'name': 'Red Velvet Muffin',
      'image': 'https://images.unsplash.com/photo-1588195538326-c5b1e9f80a1b?w=300',
      'rating': '4.4',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Rich red velvet muffin with cream cheese frosting.',
    },
    {
      'name': 'Vada Pav Duo',
      'image': 'https://images.unsplash.com/photo-1606491956689-2ea866880c84?w=300',
      'rating': '4.8',
      'isVeg': true,
      'isBestseller': false,
      'description': 'The classic Mumbai burger - 2 pieces with chutney.',
    },
    {
      'name': 'Masala Lemonade',
      'image': 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=300',
      'rating': '4.3',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Zesty lemonade with a blend of Indian spices.',
    },
    {
      'name': 'Veg Hakka Noodles',
      'image': 'assets/images/food/noodles.jpg',
      'rating': '4.2',
      'isVeg': true,
      'isBestseller': false,
      'description': 'Classic stir-fried noodles with crisp vegetables.',
    },
    {
      'name': 'Choco Lava Sundae',
      'image': 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=300',
      'rating': '4.9',
      'isVeg': true,
      'isBestseller': true,
      'description': 'Vanilla ice cream topped with warm chocolate cake.',
    },
  ];
}

class NinetyNineStoreScreen extends StatefulWidget {
  const NinetyNineStoreScreen({super.key});

  @override
  State<NinetyNineStoreScreen> createState() => _NinetyNineStoreScreenState();
}

class _NinetyNineStoreScreenState extends State<NinetyNineStoreScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Veg', 'Non-Veg', 'Bestseller', 'Ratings 4.5+'];

  List<Map<String, dynamic>> get _filteredItems {
    return NinetyNineStoreData.allItems.where((item) {
      if (_selectedFilter == 'All') return true;
      if (_selectedFilter == 'Veg') return item['isVeg'] == true;
      if (_selectedFilter == 'Non-Veg') return item['isVeg'] == false;
      if (_selectedFilter == 'Bestseller') return item['isBestseller'] == true;
      if (_selectedFilter == 'Ratings 4.5+') return double.parse(item['rating']) >= 4.5;
      return true;
    }).toList();
  }

  List<Map<String, dynamic>> get _bestsellerItems {
    return NinetyNineStoreData.allItems.where((item) => item['isBestseller'] == true).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildModernHeader(context),
            const SizedBox(height: AppTheme.spacingLg),
            _buildPromoBanner(),
            const SizedBox(height: AppTheme.spacingXl),
            
            _buildSectionTitle("EXPLORE BY TYPE"),
            const SizedBox(height: AppTheme.spacingMd),
            _buildCategories(),
            
            const SizedBox(height: AppTheme.spacingXl),
            _buildSectionTitle("TOP RATED BESTSELLERS"),
            const SizedBox(height: AppTheme.spacingMd),
            _buildBestsellersScroll(),
            
            const SizedBox(height: AppTheme.spacingXl),
            _buildStickyFilters(),
            const SizedBox(height: AppTheme.spacingMd),
            _buildItemsGrid(),
            const SizedBox(height: AppTheme.spacingXl),
          ],
        ),
      ),
    );
  }

  Widget _buildModernHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/search_header_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.black.withOpacity(0.7),
              Colors.black.withOpacity(0.3),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '99 STORE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                          Text(
                            'Delicious meals at a fixed small price',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildCartBadge(),
                  ],
                ),
                const SizedBox(height: 16),
                _buildModernSearchBar(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCartBadge() {
    return Stack(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).pushNamed('/cart'),
          icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 28),
        ),
        Positioned(
          right: 6,
          top: 6,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(color: AppColors.primaryOrange, shape: BoxShape.circle),
            child: const Text('3', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Widget _buildModernSearchBar() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          Icon(Icons.search_rounded, color: Colors.grey[600], size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Search for items at ₹99',
              style: TextStyle(color: Colors.grey[500], fontSize: 14),
            ),
          ),
          VerticalDivider(color: Colors.grey[300], indent: 12, endIndent: 12),
          IconButton(
            icon: Icon(Icons.mic_none_rounded, color: Colors.grey[600]),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [Color(0xFF00C853), Color(0xFF64DD17)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Positioned(
                right: -20,
                bottom: -20,
                child: Opacity(
                  opacity: 0.3,
                  child: Icon(Icons.fastfood, size: 180, color: Colors.white),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'LIMITED TIME OFFER',
                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 10),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Flat ₹99 Store',
                      style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    const Flexible(
                      child: Text(
                        'No Hidden Charges. No Taxes.',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text('ORDER NOW', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 20,
                top: 20,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
                  child: const Center(
                    child: Text(
                      '₹99',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.textPrimary,
                letterSpacing: 0.5,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Text(
            "SEE ALL",
            style: TextStyle(color: AppColors.primaryOrange, fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 105,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: NinetyNineStoreData.categories.length,
        itemBuilder: (context, index) {
          final cat = NinetyNineStoreData.categories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Column(
              children: [
                Container(
                  width: 65,
                  height: 65,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primaryOrange.withOpacity(0.2), width: 2),
                  ),
                  child: ClipOval(
                    child: cat['image']!.startsWith('http')
                        ? Image.network(
                            cat['image']!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => _buildPlaceholderIcon(),
                          )
                        : Image.asset(
                            cat['image']!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => _buildPlaceholderIcon(),
                          ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  cat['name']!,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBestsellersScroll() {
    final bestsellers = _bestsellerItems;
    return SizedBox(
      height: 190,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: bestsellers.length,
        itemBuilder: (context, index) {
          final item = bestsellers[index];
          return Container(
            width: 260,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
                  child: item['image']!.startsWith('http')
                      ? Image.network(
                          item['image']!,
                          width: 110,
                          height: 190,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => _buildItemPlaceholder(110, 190),
                        )
                      : Image.asset(
                          item['image']!,
                          width: 110,
                          height: 190,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => _buildItemPlaceholder(110, 190),
                        ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: Colors.amber[100], borderRadius: BorderRadius.circular(4)),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.stars, color: Colors.amber[800], size: 12),
                              const SizedBox(width: 4),
                              Text('BESTSELLER', style: TextStyle(color: Colors.amber[900], fontSize: 8, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.green, size: 14),
                            const SizedBox(width: 4),
                            Text(item['rating'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('₹99', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primaryOrange)),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                              child: const Icon(Icons.add, color: Colors.white, size: 18),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStickyFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: _filters.map((filter) {
          final isSelected = _selectedFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (val) {
                setState(() => _selectedFilter = filter);
              },
              backgroundColor: Colors.white,
              selectedColor: AppColors.primaryOrange.withOpacity(0.15),
              checkmarkColor: AppColors.primaryOrange,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.primaryOrange : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 13,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: isSelected ? AppColors.primaryOrange : Colors.grey[300]!),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildItemsGrid() {
    final items = _filteredItems;
    if (items.isEmpty) {
      return const Center(child: Padding(padding: EdgeInsets.all(40), child: Text("No items match this filter")));
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.65,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return _buildItemCard(item);
        },
      ),
    );
  }

  Widget _buildItemCard(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: item['image']!.startsWith('http')
                    ? Image.network(
                        item['image']!,
                        height: 120,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => _buildItemPlaceholder(double.infinity, 120),
                      )
                    : Image.asset(
                        item['image']!,
                        height: 120,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => _buildItemPlaceholder(double.infinity, 120),
                      ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: Icon(Icons.circle, size: 8, color: item['isVeg'] ? Colors.green : Colors.red),
                ),
              ),
              if (item['isBestseller'])
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: const BoxDecoration(
                      color: AppColors.primaryOrange,
                      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12), topRight: Radius.circular(16)),
                    ),
                    child: const Text('BEST', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(item['description'], style: TextStyle(color: Colors.grey[600], fontSize: 10), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('₹99', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black)),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.green, size: 12),
                              const SizedBox(width: 2),
                              Text(item['rating'], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.green.withOpacity(0.5)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text('ADD', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 10)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderIcon() {
    return Container(
      color: Colors.grey[200],
      child: const Icon(Icons.fastfood, color: AppColors.primaryOrange),
    );
  }

  Widget _buildItemPlaceholder(double width, double height) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[100],
      child: const Icon(Icons.fastfood, color: Colors.grey),
    );
  }
}