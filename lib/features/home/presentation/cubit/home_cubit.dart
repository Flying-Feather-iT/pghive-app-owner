import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/models/property_model.dart';
import '../../domain/repositories/property_repository.dart';

// --- State ---
abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<PropertyModel> properties;
  const HomeLoaded(this.properties);

  @override
  List<Object> get props => [properties];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}

class PropertyAdded extends HomeState {
  final PropertyModel property;
  const PropertyAdded(this.property);

  @override
  List<Object> get props => [property];
}

class PropertyUpdated extends HomeState {
  final PropertyModel property;
  const PropertyUpdated(this.property);

  @override
  List<Object> get props => [property];
}

class PropertyDeleted extends HomeState {}

// --- Cubit ---
class HomeCubit extends Cubit<HomeState> {
  final PropertyRepository propertyRepository;
  List<PropertyModel> _properties = [];

  HomeCubit({required this.propertyRepository}) : super(HomeInitial());

  Future<void> loadProperties() async {
    emit(HomeLoading());
    final result = await propertyRepository.fetchProperties();

    result.fold(
      (failure) => emit(HomeError(failure)),
      (properties) {
        _properties = properties;
        emit(HomeLoaded(List.from(_properties)));
      },
    );
  }

  Future<void> addProperty({
    required String name,
    required String type,
    required String description,
    required String address,
    required String ownerId,
    required String managerId,
  }) async {
    emit(HomeLoading());
    final result = await propertyRepository.createProperty(
      name: name,
      type: type,
      description: description,
      address: address,
      ownerId: ownerId,
      managerId: managerId,
    );

    result.fold(
      (failure) {
        emit(HomeError(failure));
        // Reload properties to restore state after error
        emit(HomeLoaded(List.from(_properties)));
      },
      (newProperty) {
        _properties.add(newProperty);
        emit(PropertyAdded(newProperty));
        emit(HomeLoaded(List.from(_properties)));
      },
    );
  }

  void updateProperty(PropertyModel updatedProperty) {
    final index = _properties.indexWhere((p) => p.id == updatedProperty.id);
    if (index != -1) {
      _properties[index] = updatedProperty;
      // We don't emit HomeLoaded here because we want to distinguish between 
      // internal updates and server-confirmed updates if needed.
      // But for local state consistency, we should emit something.
      emit(HomeLoaded(List.from(_properties)));
    }
  }

  Future<void> loadPropertyDetails(String id) async {
    final result = await propertyRepository.fetchPropertyDetails(id);
    result.fold(
      (failure) => emit(HomeError(failure)),
      (property) {
        updateProperty(property);
      },
    );
  }

  Future<void> updatePropertyOnServer(String id, Map<String, dynamic> data) async {
    emit(HomeLoading());
    final result = await propertyRepository.updateProperty(id, data);
    result.fold(
      (failure) {
        emit(HomeError(failure));
        emit(HomeLoaded(List.from(_properties)));
      },
      (updatedProperty) {
        updateProperty(updatedProperty);
        emit(PropertyUpdated(updatedProperty));
        emit(HomeLoaded(List.from(_properties)));
      },
    );
  }

  Future<void> deleteProperty(String id) async {
    emit(HomeLoading());
    final result = await propertyRepository.deleteProperty(id);
    result.fold(
      (failure) {
        emit(HomeError(failure));
        emit(HomeLoaded(List.from(_properties)));
      },
      (_) {
        _properties.removeWhere((p) => p.id == id);
        emit(PropertyDeleted());
        emit(HomeLoaded(List.from(_properties)));
      },
    );
  }
}

