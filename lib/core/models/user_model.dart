// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UserModel {
  final String id;
  final String name;
  final String email;
  final double rating;

  final String? profileImageUrl;
  final String? profileImagePublicId;

  final double? latitude;
  final double? longitude;
  final String? locationName;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.rating,
    this.profileImageUrl,
    this.profileImagePublicId,
    this.latitude,
    this.longitude,
    this.locationName,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    double? rating,
    String? profileImageUrl,
    String? profileImagePublicId,
    double? latitude,
    double? longitude,
    String? locationName,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      rating: rating ?? this.rating,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      profileImagePublicId: profileImagePublicId ?? this.profileImagePublicId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationName: locationName ?? this.locationName,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'rating': rating,
      'profileImageUrl': profileImageUrl,
      'profileImagePublicId': profileImagePublicId,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    final location = map['location'];
    final profileImage = map['profileImage'];

    return UserModel(
      id: map['_id'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      rating: (map['rating'] ?? 0).toDouble(),

      profileImageUrl: profileImage != null
          ? profileImage['url'] as String?
          : null,

      profileImagePublicId: profileImage != null
          ? profileImage['publicId'] as String?
          : null,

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
    return 'UserModel(id: $id, name: $name, email: $email, rating: $rating, profileImageUrl: $profileImageUrl, profileImagePublicId: $profileImagePublicId, latitude: $latitude, longitude: $longitude, locationName: $locationName)';
  }

  @override
  bool operator ==(covariant UserModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.email == email &&
        other.rating == rating &&
        other.profileImageUrl == profileImageUrl &&
        other.profileImagePublicId == profileImagePublicId &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.locationName == locationName;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        email.hashCode ^
        rating.hashCode ^
        profileImageUrl.hashCode ^
        profileImagePublicId.hashCode ^
        latitude.hashCode ^
        longitude.hashCode ^
        locationName.hashCode;
  }
}
