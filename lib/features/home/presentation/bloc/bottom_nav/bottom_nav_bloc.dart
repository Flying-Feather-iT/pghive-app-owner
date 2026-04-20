import 'package:flutter_bloc/flutter_bloc.dart';
import 'bottom_nav_event_state.dart';

class BottomNavBloc extends Bloc<BottomNavEvent, BottomNavState> {
  BottomNavBloc() : super(const BottomNavInitial()) {
    on<TabChanged>(_onTabChanged);
  }

  void _onTabChanged(TabChanged event, Emitter<BottomNavState> emit) {
    emit(BottomNavUpdated(event.index));
  }
}
