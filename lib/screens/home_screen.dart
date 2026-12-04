import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/restaurant_provider.dart';
import '../providers/cart_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.local_pizza, 'label': 'Pizza'},
    {'icon': Icons.lunch_dining, 'label': 'Chinese'},
    {'icon': Icons.rice_bowl, 'label': 'Biryani'},
    {'icon': Icons.fastfood, 'label': 'Burgers'},
    {'icon': Icons.cake, 'label': 'Desserts'},
    {'icon': Icons.local_cafe, 'label': 'Drinks'},
  ];

  @override
  Widget build(BuildContext context) {
    final restaurantProvider = Provider.of<RestaurantProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    final restaurants = restaurantProvider.restaurants;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildModernSearchHeader(context),
            const SizedBox(height: AppTheme.spacingXl),
            _buildCategories(),
            const SizedBox(height: AppTheme.spacingXl),
            _buildFastDeliverySection(),
            const SizedBox(height: AppTheme.spacingXl),
            _buildWhatsOnYourMindSection(),
            const SizedBox(height: AppTheme.spacingXl),
            _buildPromoBanner(),
            const SizedBox(height: AppTheme.spacingXl),
            _buildMoreOnFoodieSection(),
            const SizedBox(height: AppTheme.spacingXl),
            _buildExploreRestaurantsSection(),
            const SizedBox(height: AppTheme.spacingXl),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, CartProvider cartProvider) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Row(
        children: [
          const Icon(
            Icons.location_on,
            color: AppColors.primaryOrange,
            size: 20,
          ),
          const SizedBox(width: AppTheme.spacingSm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Deliver to',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textHint,
                  fontWeight: FontWeight.normal,
                ),
              ),
              Row(
                children: const [
                  Text(
                    'New York',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: AppColors.textPrimary,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).pushNamed('/cart'),
              icon: const Icon(Icons.shopping_bag_outlined),
              color: AppColors.textPrimary,
            ),
            if (cartProvider.itemCount > 0)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    cartProvider.itemCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        IconButton(
          onPressed: () => Navigator.of(context).pushNamed('/profile'),
          icon: const CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.primaryOrange,
            child: Icon(Icons.person, size: 18, color: Colors.white),
          ),
        ),
        const SizedBox(width: AppTheme.spacingSm),
      ],
    );
  }

  bool _isVegOnly = false;

  Widget _buildModernSearchHeader(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/search_header_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.black.withOpacity(0.4),
              Colors.black.withOpacity(0.2),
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
              // Top row - Location and profile
              Row(
                children: [
                  // Location selector
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed('/location'),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.white,
                            size: 22,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'Home',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Icon(
                                      Icons.keyboard_arrow_down,
                                      color: Colors.white70,
                                      size: 20,
                                    ),
                                  ],
                                ),
                                const Text(
                                  '123 Main Street, New York',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // 99 Store button
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed('/99store');
                    },
                    child: const Text(
                      '99 STORE',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Profile and cart icons
                  IconButton(
                    onPressed: () => Navigator.of(context).pushNamed('/cart'),
                    icon: const Icon(Icons.shopping_bag_outlined),
                    color: Colors.white,
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pushNamed('/profile'),
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.person, size: 20, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Search bar row
              Row(
                children: [
                  // Search bar
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed('/search'),
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 16),
                            Icon(
                              Icons.search,
                              color: Colors.grey[500],
                              size: 22,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Search for food or restaurants',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.mic,
                              color: Colors.grey[500],
                              size: 22,
                            ),
                            const SizedBox(width: 16),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // VEG filter toggle
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isVegOnly = !_isVegOnly;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: _isVegOnly ? Colors.green : Colors.grey[300],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: _isVegOnly
                                ? const Icon(Icons.check, color: Colors.white, size: 12)
                                : null,
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'VEG',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hey! Good afternoon',
            style: AppTextStyles.h2.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppTheme.spacingSm),
          Text(
            'What would you like to eat today?',
            style: AppTextStyles.body2,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
      child: GestureDetector(
        onTap: () => Navigator.of(context).pushNamed('/search'),
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            boxShadow: AppTheme.shadowElevation1,
          ),
          child: Row(
            children: [
              const SizedBox(width: AppTheme.spacingLg),
              const Icon(
                Icons.search,
                color: AppColors.textHint,
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Text(
                'Search for restaurants or dishes...',
                style: AppTextStyles.body2.copyWith(
                  color: AppColors.textHint,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          return Container(
            margin: const EdgeInsets.only(right: AppTheme.spacingMd),
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: index == 0
                        ? AppColors.primaryOrange
                        : Colors.white,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                    boxShadow: AppTheme.shadowElevation1,
                  ),
                  child: Icon(
                    category['icon'],
                    color: index == 0
                        ? Colors.white
                        : AppColors.primaryOrange,
                    size: 28,
                  ),
                ),
                const SizedBox(height: AppTheme.spacingSm),
                Text(
                  category['label'],
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOffersSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Offers for you', style: AppTextStyles.h3),
              TextButton(
                onPressed: () {},
                child: const Text('See all'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.spacingMd),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
            itemCount: 3,
            itemBuilder: (context, index) {
              return Container(
                width: 280,
                margin: const EdgeInsets.only(right: AppTheme.spacingMd),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryOrange, AppColors.primaryDeepOrange],
                  ),
                  borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
                  boxShadow: AppTheme.shadowElevation2,
                ),
                padding: const EdgeInsets.all(AppTheme.spacingLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacingMd,
                        vertical: AppTheme.spacingSm,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                      ),
                      child: const Text(
                        '50% OFF',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingSm),
                    const Text(
                      'On your first order',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingXs),
                    const Text(
                      'Use code: FIRST50',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Fast Delivery restaurant data
  static final List<Map<String, String>> _fastDeliveryRestaurants = [
    {'name': 'KFC', 'price': '₹200', 'time': '15-20 min', 'image': 'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?w=200'},
    {'name': 'Biryani Point', 'price': '₹180', 'time': '20-25 min', 'image': 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=200'},
    {'name': 'Family Pack', 'price': '₹350', 'time': '25-30 min', 'image': 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=200'},
    {'name': 'Kings Broast', 'price': '₹250', 'time': '15-20 min', 'image': 'https://images.unsplash.com/photo-1562967914-608f82629710?w=200'},
    {'name': 'AK Biryani', 'price': '₹220', 'time': '20-25 min', 'image': 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=200'},
    {'name': 'Aniq Cafe', 'price': '₹150', 'time': '10-15 min', 'image': 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=200'},
    {'name': 'Varshitha Food', 'price': '₹120', 'time': '15-20 min', 'image': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=200'},
    {'name': 'Jupalli Spices', 'price': '₹280', 'time': '25-30 min', 'image': 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=200'},
    {'name': 'Grand Navayuga', 'price': '₹400', 'time': '30-35 min', 'image': 'https://images.unsplash.com/photo-1596797038530-2c107229654b?w=200'},
    {'name': 'Fry Daddy', 'price': '₹180', 'time': '15-20 min', 'image': 'assets/images/food/fries.jpg'},
    {'name': 'Chill Bro', 'price': '₹100', 'time': '10-15 min', 'image': 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=200'},
    {'name': 'Lassi Love', 'price': '₹80', 'time': '10-15 min', 'image': 'assets/images/food/lassi.jpg'},
  ];

  Widget _buildFastDeliverySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.bolt,
                  color: AppColors.primaryOrange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text('FAST DELIVERY', style: AppTextStyles.h3.copyWith(
                color: AppColors.primaryOrange,
                fontWeight: FontWeight.bold,
              )),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text('See all'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          child: Text(
            'Delivered in 15-30 minutes',
            style: AppTextStyles.body2.copyWith(color: AppColors.textHint),
          ),
        ),
        const SizedBox(height: AppTheme.spacingMd),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
            itemCount: _fastDeliveryRestaurants.length,
            itemBuilder: (context, index) {
              final restaurant = _fastDeliveryRestaurants[index];
              return Container(
                width: 140,
                margin: const EdgeInsets.only(right: AppTheme.spacingMd),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                  boxShadow: AppTheme.shadowElevation1,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Restaurant Image
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(AppTheme.radiusMedium),
                      ),
                      child: Stack(
                        children: [
                          restaurant['image']!.startsWith('http')
                              ? Image.network(
                                  restaurant['image']!,
                                  height: 90,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                    height: 90,
                                    color: AppColors.backgroundGray,
                                    child: const Center(
                                      child: Icon(Icons.restaurant, size: 40, color: AppColors.textHint),
                                    ),
                                  ),
                                )
                              : Image.asset(
                                  restaurant['image']!,
                                  height: 90,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                    height: 90,
                                    color: AppColors.backgroundGray,
                                    child: const Center(
                                      child: Icon(Icons.restaurant, size: 40, color: AppColors.textHint),
                                    ),
                                  ),
                                ),
                          // Delivery time badge
                          Positioned(
                            bottom: 6,
                            left: 6,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(4),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.access_time_filled,
                                    size: 12,
                                    color: AppColors.primaryOrange,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    restaurant['time']!,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Restaurant Info
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            restaurant['name']!,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                restaurant['price']!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryOrange,
                                ),
                              ),
                              const Text(
                                ' for one',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textHint,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // What's On Your Mind food categories
  static final List<Map<String, String>> _whatsOnYourMindItems = [
    {'name': 'Pizzas', 'image': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=150'},
    {'name': 'Cakes', 'image': 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=150'},
    {'name': 'Noodles', 'image': 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=150'},
    {'name': 'Samosa', 'image': 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=150'},
    {'name': 'Bonda', 'image': 'https://images.unsplash.com/photo-1606491956689-2ea866880c84?w=150'},
    {'name': 'Poori', 'image': 'assets/images/food/poori.jpg'},
    {'name': 'Pancakes', 'image': 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=150'},
    {'name': 'Parotta', 'image': 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=150'},
    {'name': 'Juice', 'image': 'https://images.unsplash.com/photo-1534353473418-4cfa6c56fd38?w=150'},
    {'name': 'Sandwich', 'image': 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=150'},
    {'name': 'Idli', 'image': 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=150'},
    {'name': 'Shake', 'image': 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=150'},
    {'name': 'Rolls', 'image': 'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?w=150'},
    {'name': 'Ice Cream', 'image': 'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?w=150'},
    {'name': 'Burgers', 'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=150'},
    {'name': 'Shawarma', 'image': 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?w=150'},
  ];

  Widget _buildWhatsOnYourMindSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.lightbulb_outline,
                  color: AppColors.primaryOrange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text("WHAT'S ON YOUR MIND", style: AppTextStyles.h3.copyWith(
                color: AppColors.primaryOrange,
                fontWeight: FontWeight.bold,
              )),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.spacingMd),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
            itemCount: _whatsOnYourMindItems.length,
            itemBuilder: (context, index) {
              final item = _whatsOnYourMindItems[index];
              return Container(
                width: 80,
                margin: const EdgeInsets.only(right: AppTheme.spacingMd),
                child: Column(
                  children: [
                    // Circular Image
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: item['image']!.startsWith('http')
                            ? Image.network(
                                item['image']!,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  width: 70,
                                  height: 70,
                                  color: AppColors.backgroundGray,
                                  child: const Icon(Icons.fastfood, size: 30, color: AppColors.textHint),
                                ),
                              )
                            : Image.asset(
                                item['image']!,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  width: 70,
                                  height: 70,
                                  color: AppColors.backgroundGray,
                                  child: const Icon(Icons.fastfood, size: 30, color: AppColors.textHint),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['name']!,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPromoBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
          child: Row(
            children: [
              // Left side - Text content
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'GET AMAZING TREATS',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryOrange,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const Text(
                        'ITEMS AT',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                          letterSpacing: 1,
                        ),
                      ),
                      Text(
                        '₹99',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryOrange,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Text(
                          'ORDER NOW',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Right side - Biryani image
              Expanded(
                flex: 2,
                child: Stack(
                  children: [
                    Positioned(
                      right: -20,
                      top: -10,
                      bottom: -10,
                      child: 'assets/images/food/biryani.jpg'.startsWith('http')
                          ? Image.network(
                              'assets/images/food/biryani.jpg',
                              width: 160,
                              height: 160,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => _buildBannerPlaceholder(),
                            )
                          : Image.asset(
                              'assets/images/food/biryani.jpg',
                              width: 160,
                              height: 160,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => _buildBannerPlaceholder(),
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBannerPlaceholder() {
    return Container(
      width: 160,
      height: 160,
      color: Colors.grey[100],
      child: const Icon(
        Icons.rice_bowl,
        size: 60,
        color: Colors.grey,
      ),
    );
  }

  // More on Foodie section items
  static final List<Map<String, dynamic>> _moreOnFoodieItems = [
    {'title': 'Best Offers', 'subtitle': 'Save up to 50%', 'icon': Icons.local_offer, 'color': Color(0xFF4CAF50)},
    {'title': 'Rewards', 'subtitle': 'Earn points', 'icon': Icons.stars, 'color': Color(0xFFFF9800)},
    {'title': 'Free Delivery', 'subtitle': 'On orders above ₹199', 'icon': Icons.delivery_dining, 'color': Color(0xFF2196F3)},
    {'title': 'New Arrivals', 'subtitle': 'Explore new dishes', 'icon': Icons.fiber_new, 'color': Color(0xFFE91E63)},
  ];

  Widget _buildMoreOnFoodieSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.explore,
                  color: AppColors.primaryOrange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text('MORE ON FOODIE', style: AppTextStyles.h3.copyWith(
                color: AppColors.primaryOrange,
                fontWeight: FontWeight.bold,
              )),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.spacingMd),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
            itemCount: _moreOnFoodieItems.length,
            itemBuilder: (context, index) {
              final item = _moreOnFoodieItems[index];
              return Container(
                width: 150,
                margin: const EdgeInsets.only(right: AppTheme.spacingMd),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                  boxShadow: AppTheme.shadowElevation1,
                  border: Border.all(color: Colors.grey.shade100),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: (item['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        color: item['color'] as Color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item['title'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item['subtitle'] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.textHint,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRestaurantsSection(List restaurants) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Popular Restaurants', style: AppTextStyles.h3),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.tune),
                color: AppColors.textPrimary,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.spacingMd),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          itemCount: restaurants.length,
          itemBuilder: (context, index) {
            final restaurant = restaurants[index];
            return _buildRestaurantCard(restaurant);
          },
        ),
      ],
    );
  }

  Widget _buildRestaurantCard(dynamic restaurant) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spacingLg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        boxShadow: AppTheme.shadowElevation1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Restaurant Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppTheme.radiusLarge),
                ),
                child: Container(
                  height: 160,
                  width: double.infinity,
                  color: AppColors.backgroundGray,
                  child: const Icon(
                    Icons.restaurant,
                    size: 60,
                    color: AppColors.textHint,
                  ),
                ),
              ),
              Positioned(
                top: AppTheme.spacingMd,
                right: AppTheme.spacingMd,
                child: Container(
                  padding: const EdgeInsets.all(AppTheme.spacingSm),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: AppTheme.shadowElevation1,
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    size: 20,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (restaurant.deliveryFee == 0)
                Positioned(
                  bottom: AppTheme.spacingMd,
                  left: AppTheme.spacingMd,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacingMd,
                      vertical: AppTheme.spacingSm,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.offerGreen,
                      borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                    ),
                    child: const Text(
                      'FREE DELIVERY',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          // Restaurant Info
          Padding(
            padding: const EdgeInsets.all(AppTheme.spacingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  restaurant.name,
                  style: AppTextStyles.h4,
                ),
                const SizedBox(height: AppTheme.spacingXs),
                Text(
                  restaurant.category,
                  style: AppTextStyles.body2,
                ),
                const SizedBox(height: AppTheme.spacingMd),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacingSm,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            restaurant.rating.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppTheme.spacingMd),
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: AppColors.textHint,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      restaurant.deliveryTime,
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(width: AppTheme.spacingMd),
                    const Icon(
                      Icons.delivery_dining,
                      size: 16,
                      color: AppColors.textHint,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      restaurant.deliveryFee == 0
                          ? 'Free'
                          : '\$${restaurant.deliveryFee}',
                      style: AppTextStyles.caption,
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

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 0) {
            // Already on home
          }
          if (index == 1) Navigator.of(context).pushNamed('/search');
          if (index == 2) Navigator.of(context).pushNamed('/99store');
          if (index == 3) Navigator.of(context).pushNamed('/orders');
          if (index == 4) Navigator.of(context).pushNamed('/profile');
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryOrange,
        unselectedItemColor: AppColors.textHint,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: '99 Store',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Explore Restaurants Data
  static final List<Map<String, String>> _exploreRestaurants = [
    {
      'name': 'Belgian Waffles',
      'image': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=200',
      'rating': '4.5',
      'time': '30-35 mins',
      'distance': '2.5 km',
      'offer': '20% OFF'
    },
    {
      'name': 'KFC',
      'image': 'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?w=200',
      'rating': '4.2',
      'time': '20-25 mins',
      'distance': '1.2 km',
      'offer': '15% OFF'
    },
    {
      'name': 'Aniq Cafe',
      'image': 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=200',
      'rating': '4.0',
      'time': '15-20 mins',
      'distance': '3.0 km',
      'offer': '10% OFF'
    },
    {
      'name': 'Sri Narmada Fast Foods',
      'image': 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=200',
      'rating': '3.8',
      'time': '25-30 mins',
      'distance': '4.5 km',
      'offer': ''
    },
    {
      'name': "King's Bakery",
      'image': 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=200',
      'rating': '4.3',
      'time': '10-15 mins',
      'distance': '0.8 km',
      'offer': 'Buy 1 Get 1'
    },
    {
      'name': 'Pizza Hut',
      'image': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=200',
      'rating': '4.1',
      'time': '40-45 mins',
      'distance': '5.0 km',
      'offer': '50% OFF'
    },
    {
      'name': 'Bruhathi Kitchens',
      'image': 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=200',
      'rating': '4.6',
      'time': '35-40 mins',
      'distance': '2.0 km',
      'offer': '20% OFF'
    },
    {
      'name': 'Dawaat Biryani Point',
      'image': 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=200',
      'rating': '4.4',
      'time': '25-30 mins',
      'distance': '3.5 km',
      'offer': 'Free Coke'
    },
    {
      'name': 'Fry Daddy',
      'image': 'https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?w=200',
      'rating': '3.9',
      'time': '15-20 mins',
      'distance': '1.5 km',
      'offer': ''
    },
    {
      'name': 'Lassi Love',
      'image': 'https://images.unsplash.com/photo-1543339308-43e59d6b73a6?w=200',
      'rating': '4.7',
      'time': '10-15 mins',
      'distance': '0.5 km',
      'offer': '10% OFF'
    },
    {
      'name': 'Famous Bakery',
      'image': 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=200',
      'rating': '4.2',
      'time': '20-25 mins',
      'distance': '1.8 km',
      'offer': ''
    },
    {
      'name': 'Shaaz Biryani Restaurant',
      'image': 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=200',
      'rating': '4.3',
      'time': '30-35 mins',
      'distance': '3.2 km',
      'offer': '15% OFF'
    },
    {
      'name': 'Vibrant Vibes',
      'image': 'https://images.unsplash.com/photo-1596797038530-2c107229654b?w=200',
      'rating': '4.0',
      'time': '25-30 mins',
      'distance': '2.8 km',
      'offer': '20% OFF'
    },
    {
      'name': 'Karims Biryani Point',
      'image': 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=200',
      'rating': '4.5',
      'time': '35-40 mins',
      'distance': '4.0 km',
      'offer': 'Free Delivery'
    },
    {
      'name': 'Chill Bro',
      'image': 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=200',
      'rating': '3.8',
      'time': '15-20 mins',
      'distance': '1.0 km',
      'offer': ''
    },
    {
      'name': 'Pizza Corner',
      'image': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=200',
      'rating': '4.6',
      'time': '40-45 mins',
      'distance': '5.5 km',
      'offer': '30% OFF'
    },
    {
      'name': 'Jupalli Spices',
      'image': 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=200',
      'rating': '4.2',
      'time': '25-30 mins',
      'distance': '2.2 km',
      'offer': '10% OFF'
    },
  ];

  Widget _buildExploreRestaurantsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'EXPLORE RESTAURANTS->',
                style: AppTextStyles.h3.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.spacingMd),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
          itemCount: _exploreRestaurants.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final restaurant = _exploreRestaurants[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Left Side - Image
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                    child: Stack(
                      children: [
                        Image.network(
                          restaurant['image']!,
                          width: 110,
                          height: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 110,
                              height: 120,
                              color: AppColors.backgroundGray,
                              child: const Icon(
                                Icons.restaurant,
                                color: AppColors.textHint,
                                size: 30,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  // Right Side - Details
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            restaurant['name']!,
                            style: AppTextStyles.h4.copyWith(
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                size: 16,
                                color: AppColors.success,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                restaurant['rating']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time_filled,
                                size: 14,
                                color: AppColors.textHint,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                restaurant['time']!,
                                style: AppTextStyles.caption,
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 6),
                                child: CircleAvatar(
                                  radius: 2,
                                  backgroundColor: AppColors.textHint,
                                ),
                              ),
                              const Icon(
                                Icons.place,
                                size: 14,
                                color: AppColors.textHint,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                restaurant['distance']!,
                                style: AppTextStyles.caption,
                              ),
                            ],
                          ),
                          if (restaurant['offer']!.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                restaurant['offer']!,
                                style: const TextStyle(
                                  color: AppColors.primaryOrange,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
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
      ],
    );
  }
}