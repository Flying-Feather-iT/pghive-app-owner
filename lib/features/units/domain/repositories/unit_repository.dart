import 'package:fpdart/fpdart.dart';
import 'package:pghive/features/units/domain/models/unit_model.dart';

abstract class UnitRepository {
  Future<Either<String, List<UnitModel>>> fetchUnits(String propertyId);
  Future<Either<String, UnitModel>> addUnit(String propertyId, Map<String, dynamic> unitData);
  Future<Either<String, UnitModel>> fetchUnitDetails(String unitId);
  Future<Either<String, UnitModel>> updateUnit(String unitId, Map<String, dynamic> data);
  Future<Either<String, void>> deleteUnit(String unitId);
}
