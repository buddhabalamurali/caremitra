import 'package:caremitra/spalsh_screen/spalsh_bloc.dart';
import 'package:caremitra/spalsh_screen/spalsh_event.dart';
import 'package:caremitra/spalsh_screen/spalsh_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';



class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashBloc()..add(const SplashStarted()),
      child: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is SplashFinished) {
             context.go("/welcome");
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SizedBox.expand(
            child: Image.asset(
              'assets/app_icons/spalsh.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Text(
                    'CareMitra',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0878D1),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}