import 'package:flutter/material.dart';
import '../models/models.dart';

class LocationProvider extends ChangeNotifier {
  Location? _currentLocation;
  Location? _pickupLocation;
  Location? _dropoffLocation;
  bool _isLoading = false;
  String? _errorMessage;
  List<Location> _recentLocations = [];

  Location? get currentLocation => _currentLocation;
  Location? get pickupLocation => _pickupLocation;
  Location? get dropoffLocation => _dropoffLocation;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Location> get recentLocations => _recentLocations;

  Future<void> getCurrentLocation() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

      _currentLocation = Location(
        latitude: 33.6844,
        longitude: 74.3355,
        address: '123 Main Street, Islamabad',
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> setPickupLocation(Location location) async {
    try {
      _pickupLocation = location;
      if (!_recentLocations.any((l) => l.address == location.address)) {
        _recentLocations.insert(0, location);
        if (_recentLocations.length > 5) {
          _recentLocations.removeLast();
        }
      }
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> setDropoffLocation(Location location) async {
    try {
      _dropoffLocation = location;
      if (!_recentLocations.any((l) => l.address == location.address)) {
        _recentLocations.insert(0, location);
        if (_recentLocations.length > 5) {
          _recentLocations.removeLast();
        }
      }
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<List<Location>> searchLocations(String query) async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 500));

      final results = [
        Location(
          latitude: 33.6844,
          longitude: 74.3355,
          address: '$query - Street 1',
        ),
        Location(
          latitude: 33.7397,
          longitude: 73.1785,
          address: '$query - Street 2',
        ),
        Location(
          latitude: 33.5731,
          longitude: 74.3520,
          address: '$query - Street 3',
        ),
      ];

      _isLoading = false;
      notifyListeners();
      return results;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return [];
    }
  }

  void clearLocations() {
    _pickupLocation = null;
    _dropoffLocation = null;
    notifyListeners();
  }
}
