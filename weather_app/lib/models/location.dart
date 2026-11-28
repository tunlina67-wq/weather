/// A city the user can pick from the drawer.
///
/// Preset cities have no [id]. Cities the user saved come from the
/// backend (TiDB) and carry the row id, which is needed to delete them.
class Location {
  final int? id;
  final String name;
  final String country;
  final double latitude;
  final double longitude;

  const Location({
    this.id,
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  String get label => country.isEmpty ? name : '$name, $country';

  bool get isSaved => id != null;

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'] as int?,
      name: json['name'] as String,
      country: (json['country'] ?? '') as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'name': name,
        'country': country,
        'latitude': latitude,
        'longitude': longitude,
      };

  /// Two locations are the same place if name and coordinates match.
  bool samePlace(Location other) =>
      name == other.name &&
      (latitude - other.latitude).abs() < 0.001 &&
      (longitude - other.longitude).abs() < 0.001;
}
