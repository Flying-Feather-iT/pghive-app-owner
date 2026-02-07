import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// --- State ---
abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<String> properties; // Mock property list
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
      emit(const HomeLoaded(['Sunny Villa', 'City Apartment', 'Beach House']));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
