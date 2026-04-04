class User {
  final String id;
  final String email;
  final String name;
  final String phone;
  final String profileImage;
  final double rating;
  final int trips;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    required this.profileImage,
    this.rating = 5.0,
    this.trips = 0,
  });

  factory User.fromMap(Map<String, dynamic> data) {
    return User(
      id: data['id'] ?? '',
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      phone: data['phone'] ?? '',
      profileImage: data['profileImage'] ?? '',
      rating: (data['rating'] ?? 5.0).toDouble(),
      trips: data['trips'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'profileImage': profileImage,
      'rating': rating,
      'trips': trips,
    };
  }
}

class Location {
  final double latitude;
  final double longitude;
  final String address;

  Location({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  factory Location.fromMap(Map<String, dynamic> data) {
    return Location(
      latitude: data['latitude'] ?? 0.0,
      longitude: data['longitude'] ?? 0.0,
      address: data['address'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
    };
  }
}

class Ride {
  final String id;
  final String userId;
  final String driverId;
  final Location pickupLocation;
  final Location dropoffLocation;
  final DateTime createdAt;
  final RideStatus status;
  final double estimatedFare;
  final String rideType;
  final int estimatedDuration;

  Ride({
    required this.id,
    required this.userId,
    required this.driverId,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.createdAt,
    required this.status,
    required this.estimatedFare,
    required this.rideType,
    required this.estimatedDuration,
  });

  factory Ride.fromMap(Map<String, dynamic> data) {
    return Ride(
      id: data['id'] ?? '',
      userId: data['userId'] ?? '',
      driverId: data['driverId'] ?? '',
      pickupLocation: Location.fromMap(data['pickupLocation'] ?? {}),
      dropoffLocation: Location.fromMap(data['dropoffLocation'] ?? {}),
      createdAt: DateTime.parse(data['createdAt'] ?? DateTime.now().toString()),
      status: RideStatus.values.byName(data['status'] ?? 'pending'),
      estimatedFare: (data['estimatedFare'] ?? 0.0).toDouble(),
      rideType: data['rideType'] ?? 'UberX',
      estimatedDuration: data['estimatedDuration'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'driverId': driverId,
      'pickupLocation': pickupLocation.toMap(),
      'dropoffLocation': dropoffLocation.toMap(),
      'createdAt': createdAt.toString(),
      'status': status.name,
      'estimatedFare': estimatedFare,
      'rideType': rideType,
      'estimatedDuration': estimatedDuration,
    };
  }
}

enum RideStatus { pending, accepted, onTheWay, arrived, completed, cancelled }

class Driver {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final double rating;
  final int trips;
  final String vehicleType;
  final String vehiclePlate;
  final bool isOnline;
  final Location currentLocation;

  Driver({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.rating,
    required this.trips,
    required this.vehicleType,
    required this.vehiclePlate,
    required this.isOnline,
    required this.currentLocation,
  });

  factory Driver.fromMap(Map<String, dynamic> data) {
    return Driver(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      profileImage: data['profileImage'] ?? '',
      rating: (data['rating'] ?? 5.0).toDouble(),
      trips: data['trips'] ?? 0,
      vehicleType: data['vehicleType'] ?? '',
      vehiclePlate: data['vehiclePlate'] ?? '',
      isOnline: data['isOnline'] ?? false,
      currentLocation: Location.fromMap(data['currentLocation'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profileImage': profileImage,
      'rating': rating,
      'trips': trips,
      'vehicleType': vehicleType,
      'vehiclePlate': vehiclePlate,
      'isOnline': isOnline,
      'currentLocation': currentLocation.toMap(),
    };
  }
}
