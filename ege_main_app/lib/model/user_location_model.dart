/// Added 02/08/2025
/// Location FLow
class UserLocation {
  String id;
  String userId;
  double latitude;
  double longitude;
  String address;
  String? label;
  String createdAt;
  String updatedAt;
  int version;

  UserLocation({
    required this.id,
    required this.userId,
    required this.latitude,
    required this.longitude,
    required this.address,
    this.label,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory UserLocation.fromJson(Map<String, dynamic> json) {
    return UserLocation(
      id: json['_id'],
      userId: json['userId'],
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] ?? '',
      label: json['label'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      version: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'label': label,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': version,
    };
  }
}

class UserLocationsResponse {
  List<UserLocation> userLocations;

  UserLocationsResponse({required this.userLocations});

  factory UserLocationsResponse.fromJson(Map<String, dynamic> json) {
    var list = json['userLocations'] as List;
    List<UserLocation> userLocationsList = list.map((i) => UserLocation.fromJson(i)).toList();
    return UserLocationsResponse(userLocations: userLocationsList);
  }

  Map<String, dynamic> toJson() {
    return {
      'userLocations': userLocations.map((v) => v.toJson()).toList(),
    };
  }
}
