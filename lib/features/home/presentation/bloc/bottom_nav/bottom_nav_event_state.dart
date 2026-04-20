import 'package:equatable/equatable.dart';

abstract class BottomNavEvent extends Equatable {
  const BottomNavEvent();

  @override
  List<Object> get props => [];
}

class TabChanged extends BottomNavEvent {
  final int index;

  const TabChanged(this.index);

  @override
  List<Object> get props => [index];
}

abstract class BottomNavState extends Equatable {
  final int currentIndex;
  const BottomNavState(this.currentIndex);

  @override
  List<Object> get props => [currentIndex];
}

class BottomNavInitial extends BottomNavState {
  const BottomNavInitial() : super(0);
}

class BottomNavUpdated extends BottomNavState {
  const BottomNavUpdated(super.currentIndex);
}
