import 'package:caremitra/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../screens/bookings/booking_confirmation_screen.dart';
import '../../screens/bookings/booking_screen.dart';
import '../../screens/bookings/my_bookings_screen.dart';
import '../../screens/caregiver_details_screen.dart';
import '../../home/models/care_service.dart';
import '../../screens/bookings/booking_actions_screen.dart';

import '../../screens/favorites_screen.dart';
import '../../screens/login_screen.dart';
import '../../screens/profile_screen.dart';
import '../../screens/profile_settings_screens.dart';
import '../../screens/service_listing.dart';
import '../../screens/signup_screen.dart';
import '../../spalsh_screen/splash_screen.dart';
import '../../welcome/welcome_screen.dart';



class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/welcome',
        name: 'welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/services/:id',
        builder: (context, state) {
          final service = state.extra as CareService;

          return ServiceListingScreen(
            categoryName: service.title,
          );
        },
      ),
      GoRoute(
        path: '/caregiver-details',
        name: 'caregiver-details',
        builder: (context, state) {
          final caregiver = state.extra as Map<String, dynamic>;

          return CaregiverDetailsScreen(
            caregiver: caregiver,
          );
        },
      ),
      GoRoute(
        path: '/booking',
        name: 'booking',
        builder: (context, state) {
          final caregiver = state.extra;

          if (caregiver is! Map<String, dynamic>) {
            return const Scaffold(
              body: Center(
                child: Text('Caregiver information not found'),
              ),
            );
          }

          return BookingScreen(caregiver: caregiver);
        },
      ),
      GoRoute(
        path: '/booking-actions',
        builder: (context, state) {
          final booking = state.extra;

          if (booking is! Map<String, dynamic>) {
            return const Scaffold(
              body: Center(
                child: Text('Booking information not found'),
              ),
            );
          }

          return BookingActionsScreen(booking: booking);
        },
      ),
      GoRoute(
        path: '/booking-confirmation',
        name: 'booking-confirmation',
        builder: (context, state) {
          final booking = state.extra;

          if (booking is! Map<String, dynamic>) {
            return const Scaffold(
              body: Center(
                child: Text('Booking details not found'),
              ),
            );
          }

          return BookingConfirmationScreen(
            booking: booking,
          );
        },
      ),

      GoRoute(
        path: '/my-bookings',
        name: 'my-bookings',
        builder: (context, state) {
          return const MyBookingsScreen();
        },
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),

      GoRoute(
        path: '/personal-information',
        builder: (context, state) =>
        const PersonalInformationScreen(),
      ),

      GoRoute(
        path: '/saved-addresses',
        builder: (context, state) =>
        const SavedAddressesScreen(),
      ),

      GoRoute(
        path: '/notifications',
        builder: (context, state) =>
        const NotificationsScreen(),
      ),

      GoRoute(
        path: '/privacy-security',
        builder: (context, state) =>
        const PrivacySecurityScreen(),
      ),

      GoRoute(
        path: '/help-support',
        builder: (context, state) =>
        const HelpSupportScreen(),
      ),


    ],
  );
}