import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../services/api_url_file.dart';
import '../../../../services/api_error_handler.dart';
import '../../../../services/network_request.dart';
import '../../domain/models/property_model.dart';
import '../../domain/repositories/property_repository.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  Future<Map<String, String>> _getAuthHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('accessToken');
    return {
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  @override
  Future<Either<String, List<PropertyModel>>> fetchProperties() async {
    try {
      final headers = await _getAuthHeaders();
      final response = await NetworkRequest.get(
        ApiUrlFile.properties,
        headers: headers,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final logicalError = ApiErrorHandler.checkLogicalError(response);
        if (logicalError != null) return Left(logicalError);

        final List<dynamic> data = jsonDecode(response.body);
        final properties = data.map((json) => PropertyModel.fromJson(json)).toList();
        return Right(properties);
      } else {
        return Left(ApiErrorHandler.parseError(response));
      }
    } catch (e) {
      return Left('Failed to fetch properties: $e');
    }
  }

  @override
  Future<Either<String, PropertyModel>> createProperty({
    required String name,
    required String type,
    required String description,
    required String address,
    required String ownerId,
    required String managerId,
  }) async {
    try {
      final headers = await _getAuthHeaders();
      final body = {
        'name': name,
        'type': type,
        'description': description,
        'address': address,
        'ownerId': ownerId,
        'managerId': managerId,
      };

      final response = await NetworkRequest.post(
        ApiUrlFile.properties,
        body,
        headers: headers,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final logicalError = ApiErrorHandler.checkLogicalError(response);
        if (logicalError != null) return Left(logicalError);

        final data = jsonDecode(response.body);
        return Right(PropertyModel.fromJson(data));
      } else {
        return Left(ApiErrorHandler.parseError(response));
      }
    } catch (e) {
      return Left('Failed to create property: $e');
    }
  }

  @override
  Future<Either<String, PropertyModel>> fetchPropertyDetails(String id) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await NetworkRequest.get(
        '${ApiUrlFile.properties}/$id',
        headers: headers,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return Right(PropertyModel.fromJson(data));
      } else {
        return Left(ApiErrorHandler.parseError(response));
      }
    } catch (e) {
      return Left('Failed to fetch property details: $e');
    }
  }

  @override
  Future<Either<String, PropertyModel>> updateProperty(String id, Map<String, dynamic> data) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await NetworkRequest.patch(
        '${ApiUrlFile.properties}/$id',
        data,
        headers: headers,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return Right(PropertyModel.fromJson(data));
      } else {
        return Left(ApiErrorHandler.parseError(response));
      }
    } catch (e) {
      return Left('Failed to update property: $e');
    }
  }

  @override
  Future<Either<String, void>> deleteProperty(String id) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await NetworkRequest.delete(
        '${ApiUrlFile.properties}/$id',
        headers: headers,
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Right(null);
      } else {
        return Left(ApiErrorHandler.parseError(response));
      }
    } catch (e) {
      return Left('Failed to delete property: $e');
    }
  }
}
