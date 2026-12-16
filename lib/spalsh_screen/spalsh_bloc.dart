import 'package:caremitra/spalsh_screen/spalsh_event.dart';
import 'package:caremitra/spalsh_screen/spalsh_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(const SplashInitial()) {
    on<SplashStarted>(_onSplashStarted);
  }

  Future<void> _onSplashStarted(SplashStarted event, Emitter<SplashState> emit) async {
    emit(const SplashLoading());
    await Future.delayed(const Duration(seconds: 4));
    emit(const SplashFinished());
  }
}