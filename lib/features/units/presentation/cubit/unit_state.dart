import 'package:equatable/equatable.dart';
import '../../domain/models/unit_model.dart';

abstract class UnitState extends Equatable {
  const UnitState();
  @override
  List<Object?> get props => [];
}

class UnitInitial extends UnitState {}
class UnitLoading extends UnitState {}
class UnitLoaded extends UnitState {
  final List<UnitModel> units;
  const UnitLoaded(this.units);
  @override
  List<Object?> get props => [units];
}
class UnitDetailsLoaded extends UnitState {
  final UnitModel unit;
  const UnitDetailsLoaded(this.unit);
  @override
  List<Object?> get props => [unit];
}
class UnitError extends UnitState {
  final String message;
  const UnitError(this.message);
  @override
  List<Object?> get props => [message];
}
class UnitAdded extends UnitState {
  final UnitModel unit;
  const UnitAdded(this.unit);
  @override
  List<Object?> get props => [unit];
}

class UnitUpdated extends UnitState {
  final UnitModel unit;
  const UnitUpdated(this.unit);
  @override
  List<Object?> get props => [unit];
}

class UnitDeleted extends UnitState {}
