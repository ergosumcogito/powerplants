import 'dart:typed_data';
import 'package:frontend/models/plant_care_rule.dart';

class Plant {
  final String? id;
  final String name;
  final String scientificName;
  final String? description;
  final String? imageId;
  final String? groupId;
  List<PlantCareRule>? plantCareRules;
  Uint8List? image;

  Plant({
    this.id,
    required this.name,
    required this.scientificName,
    this.description,
    this.imageId,
    required this.groupId,
  });

  factory Plant.fromJson(Map<String, dynamic> json) => Plant(
        id: json['id'] as String?,
        name: json['public_name'] as String,
        scientificName: json['scientific_name'] as String,
        description: json['description'] as String?,
        imageId: json['image_id'] as String?,
        groupId: json['group_id'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'public_name': name,
        'scientific_name': scientificName,
        'description': description,
        'image_id': imageId,
        'group_id': groupId,
      };

  Plant copyWith({
    String? id,
    String? name,
    String? scientificName,
    String? description,
    String? imageId,
    String? groupId,
  }) {
    return Plant(
      id: id ?? this.id,
      name: name ?? this.name,
      scientificName: scientificName ?? this.scientificName,
      description: description ?? this.description,
      imageId: imageId ?? this.imageId,
      groupId: groupId ?? this.groupId,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Plant &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          groupId == other.groupId;

  @override
  int get hashCode => id.hashCode ^ groupId.hashCode;

  @override
  String toString() {
    return 'Plant('
        'id: $id, '
        'name: $name,'
        'scientificName: $scientificName,'
        'description: $description,'
        'imageId: $imageId,'
        'groupId: $groupId)';
  }
}
