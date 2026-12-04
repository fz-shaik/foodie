import 'package:flutter/foundation.dart';

class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  void addOrder(Order order) {
    _orders.add(order);
    notifyListeners();
  }

  void updateOrderStatus(String orderId, String status) {
    final orderIndex = _orders.indexWhere((order) => order.id == orderId);
    if (orderIndex != -1) {
      _orders[orderIndex].status = status;
      notifyListeners();
    }
  }
}

class Order {
  String id;
  String userId;
  List<OrderItem> items;
  double totalPrice;
  String status;
  DateTime orderTime;
  String deliveryAddress;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.status,
    required this.orderTime,
    required this.deliveryAddress,
  });
}

class OrderItem {
  String id;
  String name;
  int quantity;
  double price;

  OrderItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
  });
}