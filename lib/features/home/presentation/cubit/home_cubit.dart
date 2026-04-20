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
  HomeCubit() : super(HomeInitial());

  Future<void> loadProperties() async {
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
          emptyOnDate: '2026-03-15',
        ),
        const PropertyModel(
          id: 2,
          name: 'Sunrise Pg',
          status: 'empty',
          area: 'HSR Layout',
          city: 'Bengaluru',
          countryCode: 'IN',
          emptyOnDate: '',
        ),
        const PropertyModel(
          id: 3,
          name: 'City Lights',
          status: 'occupied',
          area: 'Andheri West',
          city: 'Mumbai',
          countryCode: 'IN',
          emptyOnDate: '2026-04-01',
        ),
        const PropertyModel(
          id: 4,
          name: 'Green View Accommodations',
          status: 'empty',
          area: 'Vasant Kunj',
          city: 'New Delhi',
          countryCode: 'IN',
          emptyOnDate: '',
        ),
        const PropertyModel(
          id: 5,
          name: 'Comfort Stay',
          status: 'occupied',
          area: 'Gachibowli',
          city: 'Hyderabad',
          countryCode: 'IN',
          emptyOnDate: '2026-05-10',
        ),
      ];

      emit(HomeLoaded(mockProperties));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
