import 'package:flutter_bloc/flutter_bloc.dart';

import 'welcome_event.dart';
import 'welcome_state.dart';

class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> {
  WelcomeBloc() : super(const WelcomeState()) {
    on<WelcomePageChanged>(_onPageChanged);
  }

  void _onPageChanged(
      WelcomePageChanged event,
      Emitter<WelcomeState> emit,
      ) {
    emit(
      state.copyWith(
        currentIndex: event.index,
      ),
    );
  }
}