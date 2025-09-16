class KnownLocation {
  final int id;
  final String name;
  final double latitude;
  final double longitude;
  final double radius; // in meters
  final bool dataSaverEnabled;

  KnownLocation({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.radius = 100, // default 100m
    this.dataSaverEnabled = false,
  });

  // CopyWith method
  KnownLocation copyWith({
    int? id,
    String? name,
    double? latitude,
    double? longitude,
    double? radius,
    bool? dataSaverEnabled,
  }) {
    return KnownLocation(
      id: id ?? this.id,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radius: radius ?? this.radius,
      dataSaverEnabled: dataSaverEnabled ?? this.dataSaverEnabled,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'radius': radius,
      'dataSaverEnabled': dataSaverEnabled,
    };
  }

  // Create from JSON
  factory KnownLocation.fromJson(Map<String, dynamic> json) {
    return KnownLocation(
      id: json['id'],
      name: json['name'],
      latitude: (json['latitude']).toDouble(),
      longitude: (json['longitude']).toDouble(),
      radius: (json['radius'] ?? 100).toDouble(),
      dataSaverEnabled: json['dataSaverEnabled'] ?? false,
    );
  }
}
