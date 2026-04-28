class PropertyModel {
  final int id;
  final String name;
  final String status;
  final String area;
  final String city;
  final String countryCode;
  final String? emptyOnDate;
  final double price;
  final double rating;
  final String? imageUrl;

  const PropertyModel({
    required this.id,
    required this.name,
    required this.status, // "occupied" or "empty"
    required this.area,
    required this.city,
    required this.countryCode,
    required this.price,
    required this.rating,
    this.imageUrl,
    this.emptyOnDate,
  });

  String get location => '$area, $city, $countryCode';
}

