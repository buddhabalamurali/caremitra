import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeStarted extends HomeEvent {
  const HomeStarted();
}

class HomeSearchChanged extends HomeEvent {
  final String query;

  const HomeSearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class HomeTabChanged extends HomeEvent {
  final int index;

  const HomeTabChanged(this.index);

  @override
  List<Object?> get props => [index];
}