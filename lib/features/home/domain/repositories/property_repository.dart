import 'package:fpdart/fpdart.dart';
import '../models/property_model.dart';

abstract class PropertyRepository {
  Future<Either<String, List<PropertyModel>>> fetchProperties();
  Future<Either<String, PropertyModel>> createProperty({
    required String name,
    required String type,
    required String description,
    required String address,
    required String ownerId,
    required String managerId,
  });
  Future<Either<String, PropertyModel>> fetchPropertyDetails(String id);
  Future<Either<String, PropertyModel>> updateProperty(String id, Map<String, dynamic> data);
  Future<Either<String, void>> deleteProperty(String id);
}
