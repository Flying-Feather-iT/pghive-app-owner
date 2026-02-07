class RouteModel {
  final String name;
  final String path;
  final bool isProtected;

  RouteModel({
    required this.name,
    required this.path,
    this.isProtected = false,
  });
}
