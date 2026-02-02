// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UserModel {
  final String id;
  final String? profileImage;
  final String name;
  final String email;
  final double rating;
  final double? latitude;
  final double? longitude;
  final String? locationName;

  UserModel({
    required this.id,
    this.profileImage,
    required this.name,
    required this.email,
    required this.rating,
    this.latitude,
    this.longitude,
    this.locationName,
  });

  UserModel copyWith({
    String? id,
    String? profileImage,
    String? name,
    String? email,
    double? rating,
    double? latitude,
    double? longitude,
    String? locationName,
  }) {
    return UserModel(
      id: id ?? this.id,
      profileImage: profileImage ?? this.profileImage,
      name: name ?? this.name,
      email: email ?? this.email,
      rating: rating ?? this.rating,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationName: locationName ?? this.locationName,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'profileImage': profileImage,
      'name': name,
      'email': email,
      'rating': rating,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    final location = map['location'];

    return UserModel(
      id: map['_id'] as String,
      profileImage: map['profileImage'] as String?,
      name: map['name'] as String,
      email: map['email'] as String,
      rating: (map['rating'] ?? 0).toDouble(),

      latitude: location != null && location['coordinates'] != null
          ? (location['coordinates'][1] as num).toDouble()
          : null,

      longitude: location != null && location['coordinates'] != null
          ? (location['coordinates'][0] as num).toDouble()
          : null,

      locationName: map['locationName'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserModel(id: $id, profileImage: $profileImage, name: $name, email: $email, rating: $rating, latitude: $latitude, longitude: $longitude, locationName: $locationName)';
  }

  @override
  bool operator ==(covariant UserModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.profileImage == profileImage &&
        other.name == name &&
        other.email == email &&
        other.rating == rating &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.locationName == locationName;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        profileImage.hashCode ^
        name.hashCode ^
        email.hashCode ^
        rating.hashCode ^
        latitude.hashCode ^
        longitude.hashCode ^
        locationName.hashCode;
  }
}
