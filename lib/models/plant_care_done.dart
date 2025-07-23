class PlantCareDone {
  final String? id;
  final DateTime? completedAt;
  final String? details;

  PlantCareDone({
    this.id,
    this.completedAt,
    this.details,
  });

  factory PlantCareDone.fromJson(Map<String, dynamic> json) {
    return PlantCareDone(
      id: json['id'] as String?,
      completedAt: json['completed_at'] != null
          ? DateTime.tryParse(json['completed_at'] as String)
          : null,
      details: json['details'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (completedAt != null)
        'completed_at': completedAt!.toIso8601String(),
      if (details != null) 'details': details,
    };
  }

  PlantCareDone copyWith({
    String? id,
    DateTime? completedAt,
    String? details,
  }) {
    return PlantCareDone(
      id: id ?? this.id,
      completedAt: completedAt ?? this.completedAt,
      details: details ?? this.details,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PlantCareDone) return false;
    return other.id == id && other.completedAt == completedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^ completedAt.hashCode;
  }

  @override
  String toString() {
    return 'PlantCareDone{id: $id, completedAt: $completedAt, details: $details}';
  }
}
