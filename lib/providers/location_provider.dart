import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationProvider with ChangeNotifier {
  Position? _currentPosition;
  String _currentAddress = '';
  bool _isLoading = false;
  bool _serviceEnabled = false;
  LocationPermission _permission = LocationPermission.denied;

  Position? get currentPosition => _currentPosition;
  String get currentAddress => _currentAddress;
  bool get isLoading => _isLoading;
  bool get serviceEnabled => _serviceEnabled;
  LocationPermission get permission => _permission;

  Future<void> getCurrentLocation() async {
    _isLoading = true;
    notifyListeners();

    try {
      _serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!_serviceEnabled) {
        _isLoading = false;
        notifyListeners();
        return Future.error('Location services are disabled.');
      }

      _permission = await Geolocator.checkPermission();
      if (_permission == LocationPermission.denied) {
        _permission = await Geolocator.requestPermission();
        if (_permission == LocationPermission.denied) {
          _isLoading = false;
          notifyListeners();
          return Future.error('Location permissions are denied');
        }
      }

      if (_permission == LocationPermission.deniedForever) {
        _isLoading = false;
        notifyListeners();
        return Future.error(
            'Location permissions are permanently denied, we cannot request permissions.');
      }

      _currentPosition = await Geolocator.getCurrentPosition();
      _currentAddress = await _getAddressFromCoordinates(_currentPosition!);
    } catch (e) {
      // Handle error - in a real app, you might want to show an error message
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String> _getAddressFromCoordinates(Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return "${place.name}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}";
      }
    } catch (e) {
      debugPrint("Error in geocoding: $e");
    }
    return "${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}";
  }

  void updateLocation(Position position) {
    _currentPosition = position;
    notifyListeners();
  }

  void updateAddress(String address) {
    _currentAddress = address;
    notifyListeners();
  }
}