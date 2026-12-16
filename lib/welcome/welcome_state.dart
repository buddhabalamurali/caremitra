import 'package:equatable/equatable.dart';

class WelcomeState extends Equatable {
  final int currentIndex;

  const WelcomeState({
    this.currentIndex = 0,
  });

  WelcomeState copyWith({
    int? currentIndex,
  }) {
    return WelcomeState(
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }

  @override
  List<Object?> get props => [currentIndex];
}