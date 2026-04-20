class PropertyModel {
  final int id;
  final String name;
  final String status;
  final String area;
  final String city;
  final String countryCode;
  final String? emptyOnDate;

  const PropertyModel({
    required this.id,
    required this.name,
    required this.status, // "occupied" or "empty"
    required this.area,
    required this.city,
    required this.countryCode,
    this.emptyOnDate,
  });

  String get location => '$area, $city, $countryCode';
}
