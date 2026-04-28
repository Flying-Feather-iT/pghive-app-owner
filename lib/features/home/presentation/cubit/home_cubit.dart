import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/models/property_model.dart';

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

// --- Cubit ---
class HomeCubit extends Cubit<HomeState> {
  final List<PropertyModel> _properties = [];

  HomeCubit() : super(HomeInitial());

  Future<void> loadProperties() async {
    if (_properties.isNotEmpty) {
      emit(HomeLoaded(List.from(_properties)));
      return;
    }

    emit(HomeLoading());
    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate API

      final mockProperties = [
        const PropertyModel(
          id: 1,
          name: 'Balaji PG',
          status: 'occupied',
          area: 'Koramangala',
          city: 'Bengaluru',
          countryCode: 'IN',
          price: 12000,
          rating: 4.5,
          imageUrl:
              'https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?q=80&w=2070&auto=format&fit=crop',
          emptyOnDate: '2026-03-15',
        ),
        const PropertyModel(
          id: 2,
          name: 'Sunrise Pg',
          status: 'empty',
          area: 'HSR Layout',
          city: 'Bengaluru',
          countryCode: 'IN',
          price: 8500,
          rating: 3.8,
          imageUrl:
              'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?q=80&w=2071&auto=format&fit=crop',
          emptyOnDate: '',
        ),
        const PropertyModel(
          id: 3,
          name: 'City Lights',
          status: 'occupied',
          area: 'Andheri West',
          city: 'Mumbai',
          countryCode: 'IN',
          price: 15000,
          rating: 4.2,
          imageUrl:
              'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?q=80&w=1980&auto=format&fit=crop',
          emptyOnDate: '2026-04-01',
        ),
        const PropertyModel(
          id: 4,
          name: 'Green View',
          status: 'empty',
          area: 'Vasant Kunj',
          city: 'New Delhi',
          countryCode: 'IN',
          price: 9000,
          rating: 4.0,
          imageUrl:
              'https://images.unsplash.com/photo-1493809842364-78817add7ffb?q=80&w=2070&auto=format&fit=crop',
          emptyOnDate: '',
        ),
        const PropertyModel(
          id: 5,
          name: 'Comfort Stay',
          status: 'occupied',
          area: 'Gachibowli',
          city: 'Hyderabad',
          countryCode: 'IN',
          price: 11000,
          rating: 4.7,
          imageUrl:
              'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=2070&auto=format&fit=crop',
          emptyOnDate: '2026-05-10',
        ),
      ];

      _properties.addAll(mockProperties);
      emit(HomeLoaded(List.from(_properties)));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void updateProperty(PropertyModel updatedProperty) {
    final index = _properties.indexWhere((p) => p.id == updatedProperty.id);
    if (index != -1) {
      _properties[index] = updatedProperty;
      emit(HomeLoaded(List.from(_properties)));
    }
  }

  void deleteProperty(int id) {
    _properties.removeWhere((p) => p.id == id);
    emit(HomeLoaded(List.from(_properties)));
  }
}

