import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../services/network_request.dart';
import 'package:pghive/features/units/domain/repositories/unit_repository.dart';
import 'package:pghive/features/units/domain/models/unit_model.dart';

class UnitRepositoryImpl implements UnitRepository {
  final String baseUrl = 'https://nest-pghive-staging.up.railway.app';

  Future<Map<String, String>> _getHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('accessToken');
    return {
      'Content-Type': 'application/json',
      'accept': '*/*',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  @override
  Future<Either<String, List<UnitModel>>> fetchUnits(String propertyId) async {
    try {
      final headers = await _getHeaders();
      final response = await NetworkRequest.get(
        '$baseUrl/properties/$propertyId/units',
        headers: headers,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final List<dynamic> data = jsonDecode(response.body);
        return Right(data.map((json) => UnitModel.fromJson(json)).toList());
      } else {
        return Left(_parseError(response.statusCode, response.body));
      }
    } catch (e) {
      return Left('Failed to fetch units: $e');
    }
  }

  @override
  Future<Either<String, UnitModel>> addUnit(String propertyId, Map<String, dynamic> unitData) async {
    try {
      final headers = await _getHeaders();
      final response = await NetworkRequest.post(
        '$baseUrl/properties/$propertyId/units',
        unitData,
        headers: headers,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);
        return Right(UnitModel.fromJson(data));
      } else {
        return Left(_parseError(response.statusCode, response.body));
      }
    } catch (e) {
      return Left('Failed to add unit: $e');
    }
  }

  @override
  Future<Either<String, UnitModel>> fetchUnitDetails(String unitId) async {
    try {
      final headers = await _getHeaders();
      final response = await NetworkRequest.get(
        '$baseUrl/properties/units/$unitId',
        headers: headers,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);
        return Right(UnitModel.fromJson(data));
      } else {
        return Left(_parseError(response.statusCode, response.body));
      }
    } catch (e) {
      return Left('Failed to fetch unit details: $e');
    }
  }

  @override
  Future<Either<String, UnitModel>> updateUnit(String unitId, Map<String, dynamic> data) async {
    try {
      final headers = await _getHeaders();
      final response = await NetworkRequest.patch(
        '$baseUrl/properties/units/$unitId',
        data,
        headers: headers,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);
        return Right(UnitModel.fromJson(data));
      } else {
        return Left(_parseError(response.statusCode, response.body));
      }
    } catch (e) {
      return Left('Failed to update unit: $e');
    }
  }

  @override
  Future<Either<String, void>> deleteUnit(String unitId) async {
    try {
      final headers = await _getHeaders();
      final response = await NetworkRequest.delete(
        '$baseUrl/properties/units/$unitId',
        headers: headers,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return const Right(null);
      } else {
        return Left(_parseError(response.statusCode, response.body));
      }
    } catch (e) {
      return Left('Failed to delete unit: $e');
    }
  }

  String _parseError(int statusCode, String responseBody) {
    try {
      final data = jsonDecode(responseBody);
      if (data is Map && data.containsKey('message')) {
        final message = data['message'];
        if (message is List) return message.join(', ');
        return message.toString();
      }
    } catch (_) {}
    return 'Request failed with status: $statusCode';
  }
}
