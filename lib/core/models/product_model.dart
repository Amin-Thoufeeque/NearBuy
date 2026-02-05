// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:nearbuy/core/models/user_model.dart';

class ProductModel {
  final String id;
  final UserModel user;
  final String name;
  final List<String> imageUrls;
  final List<String> imagePublicIds;
  final String category;
  final String description;
  final double price;

  final bool isActive;

  final double? distance;

  final double latitude;
  final double longitude;
  final String locationName;

  ProductModel({
    required this.id,
    required this.user,
    required this.name,
    required this.imageUrls,
    required this.imagePublicIds,
    required this.category,
    required this.description,
    required this.price,
    required this.isActive,
    this.distance,
    required this.latitude,
    required this.longitude,
    required this.locationName,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'userId': user,
      'name': name,
      'imageUrls': imageUrls,
      'imagePublicIds': imagePublicIds,
      'category': category,
      'description': description,
      'price': price,
      'isActive': isActive,
      'distance': distance,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    final images = (map['images'] as List<dynamic>? ?? []);

    return ProductModel(
      id: map['_id'] as String,
      user: UserModel.fromMap(map['user']),

      // backend uses "title"
      name: map['title'] as String,

      // extract image urls
      imageUrls: images.map((img) => img['url'] as String).toList(),

      // extract public ids
      imagePublicIds: images.map((img) => img['publicId'] as String).toList(),

      category: map['category'] as String,
      description: map['description'] as String,

      // handle int or double safely
      price: (map['price'] as num).toDouble(),

      isActive: map['isActive'] as bool,

      // distance can be null
      distance: map['distance'] != null
          ? (map['distance'] as num).toDouble()
          : null,

      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),

      locationName: map['locationName'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductModel.fromJson(String source) =>
      ProductModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
