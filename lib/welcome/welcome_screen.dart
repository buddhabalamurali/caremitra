import 'dart:async';

import 'package:caremitra/welcome/welcome_bloc.dart';
import 'package:caremitra/welcome/welcome_event.dart';
import 'package:caremitra/welcome/welcome_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';



class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  late final PageController _pageController;
  Timer? _autoScrollTimer;
  final List<String> _banners = [
    'assets/app_icons/b1.png',
    'assets/app_icons/b2.png',
    'assets/app_icons/b3.png',
    'assets/app_icons/b4.png',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }


  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(
      const Duration(seconds: 3),
          (timer) {
        if (!mounted || !_pageController.hasClients) return;

        final currentPage = _pageController.page?.round() ?? 0;

        // Stop auto-scrolling on the last banner.
        if (currentPage >= _banners.length - 1) {
          timer.cancel();
          return;
        }

        _pageController.animateToPage(
          currentPage + 1,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      },
    );
  }





  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WelcomeBloc(),
      child: BlocBuilder<WelcomeBloc, WelcomeState>(
        builder: (context, state) {
          final currentIndex = state.currentIndex;
          final isLastPage = currentIndex == _banners.length - 1;

          return Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              fit: StackFit.expand,
              children: [
                // Full-screen banner slider.
                PageView.builder(
                  controller: _pageController,
                  itemCount: _banners.length,
                  onPageChanged: (index) {
                    context.read<WelcomeBloc>().add(
                      WelcomePageChanged(index),
                    );
                  },
                  itemBuilder: (context, index) {
                    return SizedBox.expand(
                      child: Image.asset(
                        _banners[index],
                        fit: BoxFit.fill,
                        alignment: Alignment.center,
                      ),
                    );
                  },
                ),

                // Skip button.
                Positioned(
                  top: MediaQuery.paddingOf(context).top + 12,
                  right: 16,
                  child: TextButton(
                    onPressed: () => context.go('/home'),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white.withValues(
                        alpha: 0.9,
                      ),
                      foregroundColor: const Color(0xFF0878D1),
                    ),
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // Bottom controls.
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: MediaQuery.paddingOf(context).bottom + 20,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Page indicators.
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _banners.length,
                              (index) {
                            final isSelected = index == currentIndex;

                            return AnimatedContainer(
                              duration: const Duration(
                                milliseconds: 250,
                              ),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              height: 8,
                              width: isSelected ? 26 : 8,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF0878D1)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFF0878D1),
                                  width: 0.5,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),


                      if (isLastPage) ...[
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () {
                              _autoScrollTimer?.cancel();
                              context.go('/home');
                            },
                            child: const Text('Continue'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),



              ],
            ),
          );
        },
      ),
    );
  }
}