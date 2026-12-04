import 'package:flutter/foundation.dart';
import '../utils/image_constants.dart';

class RestaurantProvider with ChangeNotifier {
  List<Restaurant> _restaurants = [];

  List<Restaurant> get restaurants => _restaurants;

  RestaurantProvider() {
    // Initialize with sample data
    _restaurants = [
      Restaurant(
        id: '1',
        name: 'Burger Palace',
        description: 'Delicious burgers and fries',
        imageUrl: ImageConstants.burgerPalace,
        rating: 4.5,
        deliveryTime: '20-30 min',
        deliveryFee: 2.50,
        category: 'Fast Food',
        menu: [
          MenuItem(
            id: '101',
            name: 'Classic Burger',
            description: 'Beef patty with lettuce, tomato and cheese',
            price: 8.99,
            imageUrl: ImageConstants.classicBurger,
            category: 'Burgers',
          ),
          MenuItem(
            id: '102',
            name: 'Cheese Burger',
            description: 'Beef patty with extra cheese',
            price: 9.99,
            imageUrl: ImageConstants.cheeseBurger,
            category: 'Burgers',
          ),
          MenuItem(
            id: '103',
            name: 'French Fries',
            description: 'Crispy golden fries',
            price: 3.99,
            imageUrl: ImageConstants.fries,
            category: 'Sides',
          ),
        ],
      ),
      Restaurant(
        id: '2',
        name: 'Pizza Corner',
        description: 'Authentic Italian pizzas',
        imageUrl: ImageConstants.pizzaCorner,
        rating: 4.7,
        deliveryTime: '30-40 min',
        deliveryFee: 3.00,
        category: 'Italian',
        menu: [
          MenuItem(
            id: '201',
            name: 'Margherita Pizza',
            description: 'Tomato sauce, mozzarella and basil',
            price: 12.99,
            imageUrl: ImageConstants.margheritaPizza,
            category: 'Pizzas',
          ),
          MenuItem(
            id: '202',
            name: 'Pepperoni Pizza',
            description: 'Tomato sauce, mozzarella and pepperoni',
            price: 14.99,
            imageUrl: ImageConstants.pepperoniPizza,
            category: 'Pizzas',
          ),
        ],
      ),
      Restaurant(
        id: '3',
        name: 'Sushi Delight',
        description: 'Fresh Japanese sushi',
        imageUrl: ImageConstants.sushiDelight,
        rating: 4.8,
        deliveryTime: '25-35 min',
        deliveryFee: 4.00,
        category: 'Japanese',
        menu: [
          MenuItem(
            id: '301',
            name: 'California Roll',
            description: 'Crab, avocado and cucumber',
            price: 7.99,
            imageUrl: ImageConstants.californiaRoll,
            category: 'Sushi',
          ),
          MenuItem(
            id: '302',
            name: 'Salmon Sashimi',
            description: 'Fresh salmon slices',
            price: 9.99,
            imageUrl: ImageConstants.salmonSashimi,
            category: 'Sashimi',
          ),
        ],
      ),
    ];
  }

  void addRestaurant(Restaurant restaurant) {
    _restaurants.add(restaurant);
    notifyListeners();
  }

  Restaurant? getRestaurantById(String id) {
    return _restaurants.firstWhere((restaurant) => restaurant.id == id);
  }
}

class Restaurant {
  String id;
  String name;
  String description;
  String imageUrl;
  double rating;
  String deliveryTime;
  double deliveryFee;
  String category;
  List<MenuItem> menu;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.category,
    required this.menu,
  });
}

class MenuItem {
  String id;
  String name;
  String description;
  double price;
  String imageUrl;
  String category;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}