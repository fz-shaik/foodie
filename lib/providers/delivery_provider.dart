import 'package:flutter/foundation.dart';

class DeliveryProvider with ChangeNotifier {
  String _currentDeliveryStatus = 'preparing'; // preparing, on_the_way, delivered
  double _deliveryProgress = 0.0; // 0.0 to 1.0
  String _estimatedDeliveryTime = '25-30 min';
  Map<String, dynamic> _riderInfo = {
    'name': 'John Doe',
    'phone': '+1 (555) 123-4567',
    'vehicle': 'Bike',
    'rating': 4.8,
    'id': 'RDD-1234',
  };

  String get currentDeliveryStatus => _currentDeliveryStatus;
  double get deliveryProgress => _deliveryProgress;
  String get estimatedDeliveryTime => _estimatedDeliveryTime;
  Map<String, dynamic> get riderInfo => _riderInfo;

  void updateDeliveryStatus(String status) {
    _currentDeliveryStatus = status;
    if (status == 'preparing') {
      _deliveryProgress = 0.25;
    } else if (status == 'on_the_way') {
      _deliveryProgress = 0.65;
    } else if (status == 'delivered') {
      _deliveryProgress = 1.0;
    }
    notifyListeners();
  }

  void updateEstimatedDeliveryTime(String time) {
    _estimatedDeliveryTime = time;
    notifyListeners();
  }

  void updateRiderInfo(Map<String, dynamic> riderInfo) {
    _riderInfo = riderInfo;
    notifyListeners();
  }

  void simulateDeliveryProgress() {
    // This would be connected to real-time tracking in a real app
    // For simulation, we'll just update the status
    Future.delayed(const Duration(seconds: 5), () {
      updateDeliveryStatus('on_the_way');
    });

    Future.delayed(const Duration(seconds: 10), () {
      updateDeliveryStatus('delivered');
    });
  }
}