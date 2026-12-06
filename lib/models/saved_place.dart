class SavedPlace {
  const SavedPlace({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    this.notes = '',
    this.isVisited = false,
    this.sourceDestinationId,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String location;
  final String category;
  final String notes;
  final bool isVisited;
  final String? sourceDestinationId;
  final DateTime createdAt;
  final DateTime updatedAt;

  SavedPlace copyWith({
    String? name,
    String? location,
    String? category,
    String? notes,
    bool? isVisited,
    DateTime? updatedAt,
  }) {
    return SavedPlace(
      id: id,
      name: name ?? this.name,
      location: location ?? this.location,
      category: category ?? this.category,
      notes: notes ?? this.notes,
      isVisited: isVisited ?? this.isVisited,
      sourceDestinationId: sourceDestinationId,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'location': location,
      'category': category,
      'notes': notes,
      'isVisited': isVisited,
      'sourceDestinationId': sourceDestinationId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory SavedPlace.fromMap(Map<String, dynamic> map, String id) {
    return SavedPlace(
      id: id,
      name: (map['name'] ?? '') as String,
      location: (map['location'] ?? '') as String,
      category: (map['category'] ?? '') as String,
      notes: (map['notes'] ?? '') as String,
      isVisited: (map['isVisited'] ?? false) as bool,
      sourceDestinationId: map['sourceDestinationId'] as String?,
      createdAt: DateTime.tryParse((map['createdAt'] ?? '') as String) ??
          DateTime.now(),
      updatedAt: DateTime.tryParse((map['updatedAt'] ?? '') as String) ??
          DateTime.now(),
    );
  }
}