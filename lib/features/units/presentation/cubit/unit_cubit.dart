import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/unit_repository.dart';
import 'unit_state.dart';

class UnitCubit extends Cubit<UnitState> {
  final UnitRepository unitRepository;

  UnitCubit({required this.unitRepository}) : super(UnitInitial());

  Future<void> loadUnits(String propertyId) async {
    emit(UnitLoading());
    final result = await unitRepository.fetchUnits(propertyId);
    result.fold(
      (error) => emit(UnitError(error)),
      (units) => emit(UnitLoaded(units)),
    );
  }

  Future<void> addUnit(String propertyId, Map<String, dynamic> unitData) async {
    emit(UnitLoading());
    final result = await unitRepository.addUnit(propertyId, unitData);
    result.fold(
      (error) => emit(UnitError(error)),
      (unit) => emit(UnitAdded(unit)),
    );
  }

  Future<void> loadUnitDetails(String unitId) async {
    emit(UnitLoading());
    final result = await unitRepository.fetchUnitDetails(unitId);
    result.fold(
      (error) => emit(UnitError(error)),
      (unit) => emit(UnitDetailsLoaded(unit)),
    );
  }

  Future<void> updateUnit(String unitId, Map<String, dynamic> data) async {
    emit(UnitLoading());
    final result = await unitRepository.updateUnit(unitId, data);
    result.fold(
      (error) => emit(UnitError(error)),
      (unit) => emit(UnitUpdated(unit)),
    );
  }

  Future<void> deleteUnit(String unitId) async {
    emit(UnitLoading());
    final result = await unitRepository.deleteUnit(unitId);
    result.fold(
      (error) => emit(UnitError(error)),
      (_) => emit(UnitDeleted()),
    );
  }
}
