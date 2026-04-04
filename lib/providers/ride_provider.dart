import 'package:flutter/material.dart';
import '../models/models.dart';
import 'package:uuid/uuid.dart';

class RideProvider extends ChangeNotifier {
  Ride? _currentRide;
  List<Ride> _rideHistory = [];
  bool _isLoading = false;
  String? _errorMessage;
  List<Driver> _availableDrivers = [];
  Driver? _selectedDriver;

  Ride? get currentRide => _currentRide;
  List<Ride> get rideHistory => _rideHistory;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Driver> get availableDrivers => _availableDrivers;
  Driver? get selectedDriver => _selectedDriver;

  Future<bool> requestRide({
    required String userId,
    required Location pickupLocation,
    required Location dropoffLocation,
    required String rideType,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 2));

      const uuid = Uuid();
      _currentRide = Ride(
        id: uuid.v4(),
        userId: userId,
        driverId: '',
        pickupLocation: pickupLocation,
        dropoffLocation: dropoffLocation,
        createdAt: DateTime.now(),
        status: RideStatus.pending,
        estimatedFare: _calculateFare(rideType),
        rideType: rideType,
        estimatedDuration: 15,
      );

      _loadAvailableDrivers();

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void _loadAvailableDrivers() {
    _availableDrivers = [
      Driver(
        id: '1',
        name: 'Ahmed Hassan',
        email: 'ahmed@example.com',
        phone: '+92300123456',
        profileImage: 'https://i.pravatar.cc/150?img=1',
        rating: 4.9,
        trips: 523,
        vehicleType: 'Toyota Corolla',
        vehiclePlate: 'AHK-789',
        isOnline: true,
        currentLocation: Location(
          latitude: 33.6844,
          longitude: 74.3355,
          address: 'Near Blue Area',
        ),
      ),
      Driver(
        id: '2',
        name: 'Fatima Khan',
        email: 'fatima@example.com',
        phone: '+92321234567',
        profileImage: 'https://i.pravatar.cc/150?img=5',
        rating: 4.8,
        trips: 412,
        vehicleType: 'Honda Civic',
        vehiclePlate: 'PHR-456',
        isOnline: true,
        currentLocation: Location(
          latitude: 33.7397,
          longitude: 73.1785,
          address: 'Jinnah Avenue',
        ),
      ),
      Driver(
        id: '3',
        name: 'Muhammad Ali',
        email: 'ali@example.com',
        phone: '+92333456789',
        profileImage: 'https://i.pravatar.cc/150?img=3',
        rating: 4.7,
        trips: 356,
        vehicleType: 'Suzuki Cultus',
        vehiclePlate: 'ISB-234',
        isOnline: true,
        currentLocation: Location(
          latitude: 33.5731,
          longitude: 74.3520,
          address: 'F-10 Sector',
        ),
      ),
    ];
  }

  double _calculateFare(String rideType) {
    final fares = {
      'UberX': 250.0,
      'UberXL': 400.0,
      'UberGO': 150.0,
    };
    return fares[rideType] ?? 250.0;
  }

  Future<bool> acceptRide(Driver driver) async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

      _selectedDriver = driver;
      if (_currentRide != null) {
        _currentRide = Ride(
          id: _currentRide!.id,
          userId: _currentRide!.userId,
          driverId: driver.id,
          pickupLocation: _currentRide!.pickupLocation,
          dropoffLocation: _currentRide!.dropoffLocation,
          createdAt: _currentRide!.createdAt,
          status: RideStatus.accepted,
          estimatedFare: _currentRide!.estimatedFare,
          rideType: _currentRide!.rideType,
          estimatedDuration: _currentRide!.estimatedDuration,
        );
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateRideStatus(RideStatus status) async {
    try {
      if (_currentRide != null) {
        _currentRide = Ride(
          id: _currentRide!.id,
          userId: _currentRide!.userId,
          driverId: _currentRide!.driverId,
          pickupLocation: _currentRide!.pickupLocation,
          dropoffLocation: _currentRide!.dropoffLocation,
          createdAt: _currentRide!.createdAt,
          status: status,
          estimatedFare: _currentRide!.estimatedFare,
          rideType: _currentRide!.rideType,
          estimatedDuration: _currentRide!.estimatedDuration,
        );

        if (status == RideStatus.completed) {
          _rideHistory.insert(0, _currentRide!);
          _currentRide = null;
          _selectedDriver = null;
        }

        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> cancelRide() async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

      if (_currentRide != null) {
        await updateRideStatus(RideStatus.cancelled);
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearCurrentRide() {
    _currentRide = null;
    _selectedDriver = null;
    _availableDrivers = [];
    notifyListeners();
  }
}
