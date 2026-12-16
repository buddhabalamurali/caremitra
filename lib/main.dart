import 'package:caremitra/utils/router/app_router.dart';
import 'package:flutter/material.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(SafeArea(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'CareMitra',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0878D1),
          primary: const Color(0xFF0878D1),
          secondary: const Color(0xFF26A641),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7FBFF),
      ),
      routerConfig: AppRouter.router,
    );
  }
}