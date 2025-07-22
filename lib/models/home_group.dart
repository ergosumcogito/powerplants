import 'dart:typed_data';

import 'package:frontend/models/plant.dart';

class HomeGroup {
  final String? id;
  final String homeId;
  final String publicName;
  final String? description;
  final String? imageId;
  List<Plant>? plants;
  Uint8List? image;

  HomeGroup({
    this.id,
    required this.homeId,
    required this.publicName,
    this.description,
    this.imageId,
    this.plants,
  });

  factory HomeGroup.fromJson(Map<String, dynamic> json) {
    return HomeGroup(
      id: json['id'] ?? '',
      homeId: json['home_id'] ?? '',
      publicName: json['public_name'] ?? '',
      description: json['description'] ?? '',
      imageId: json['image_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'home_id': homeId,
      'public_name': publicName,
      'description': description,
      'image_id': imageId,
    };
  }

  HomeGroup copyWith({
    String? id,
    String? homeId,
    String? publicName,
    String? description,
    String? pictureUrl,
  }) {
    return HomeGroup(
      id: id ?? this.id,
      homeId: homeId ?? this.homeId,
      publicName: publicName ?? this.publicName,
      description: description ?? this.description,
      imageId: pictureUrl ?? this.imageId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomeGroup) return false;
    return other.id == id && other.homeId == homeId;
  }

  @override
  int get hashCode {
    return id.hashCode ^ homeId.hashCode;
  }

  @override
  String toString() {
    return 'HomeGroup{id: $id, homeId: $homeId, publicName: $publicName, description: $description, image_id: $imageId}';
  }
}
