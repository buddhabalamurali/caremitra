import 'package:equatable/equatable.dart';

abstract class WelcomeEvent extends Equatable {
  const WelcomeEvent();

  @override
  List<Object?> get props => [];
}

class WelcomePageChanged extends WelcomeEvent {
  final int index;

  const WelcomePageChanged(this.index);

  @override
  List<Object?> get props => [index];
}