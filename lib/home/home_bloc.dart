import 'package:flutter_bloc/flutter_bloc.dart';


import 'home_event.dart';
import 'home_state.dart';
import 'models/care_service.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeState()) {
    on<HomeStarted>(_onHomeStarted);
    on<HomeSearchChanged>(_onSearchChanged);
    on<HomeTabChanged>(_onTabChanged);
  }

  void _onHomeStarted(
      HomeStarted event,
      Emitter<HomeState> emit,
      ) {
    emit(
      state.copyWith(
        isLoading: false,
        services: CareService.defaultServices,
        clearError: true,
      ),
    );
  }

  void _onSearchChanged(
      HomeSearchChanged event,
      Emitter<HomeState> emit,
      ) {
    emit(
      state.copyWith(
        searchQuery: event.query,
      ),
    );
  }

  void _onTabChanged(
      HomeTabChanged event,
      Emitter<HomeState> emit,
      ) {
    emit(
      state.copyWith(
        selectedTab: event.index,
      ),
    );
  }
}