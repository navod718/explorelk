class SavedPlace {
  const SavedPlace({
    required this.id,
    required this.name,
    required this.location,
    this.isVisited = false,
    this.sourceDestinationId,
    required this.updatedAt,
    this.hasPendingWrites = false,
  });

  final String id;
  final String name;
  final String location;
  final bool isVisited;
  final String? sourceDestinationId;
  final DateTime updatedAt;
  final bool hasPendingWrites;

  SavedPlace copyWith({
    String? name,
    String? location,
    bool? isVisited,
    DateTime? updatedAt,
  }) {
    return SavedPlace(
      id: id,
      name: name ?? this.name,
      location: location ?? this.location,
      isVisited: isVisited ?? this.isVisited,
      sourceDestinationId: sourceDestinationId,
      updatedAt: updatedAt ?? this.updatedAt,
      hasPendingWrites: hasPendingWrites,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'location': location,
      'isVisited': isVisited,
      'sourceDestinationId': sourceDestinationId,
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory SavedPlace.fromMap(
    Map<String, dynamic> map,
    String id, {
    bool hasPendingWrites = false,
  }) {
    final rawUpdatedAt = map['updatedAt'];
    return SavedPlace(
      id: id,
      name: map['name'] is String ? map['name'] as String : '',
      location: map['location'] is String ? map['location'] as String : '',
      isVisited: map['isVisited'] is bool ? map['isVisited'] as bool : false,
      sourceDestinationId: map['sourceDestinationId'] is String
          ? map['sourceDestinationId'] as String
          : null,
      updatedAt: (rawUpdatedAt is String
                  ? DateTime.tryParse(rawUpdatedAt)?.toUtc()
                  : null) ??
          DateTime.now().toUtc(),
      hasPendingWrites: hasPendingWrites,
    );
  }
}
