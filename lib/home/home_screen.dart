import 'package:caremitra/home/widgets/service_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'home_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primaryBlue = Color(0xFF0878D1);
  static const Color primaryGreen = Color(0xFF26A641);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeBloc()..add(const HomeStarted()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF7FBFF),
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildHeader(context),
                      const SizedBox(height: 22),
                      _buildSearch(context),
                      const SizedBox(height: 20),
                      _buildPromoBanner(context),
                      const SizedBox(height: 28),
                      _buildSectionHeader(context),
                      const SizedBox(height: 14),
                      _buildServiceGrid(context, state),
                      const SizedBox(height: 28),
                      _buildWhyChooseSection(),
                      const SizedBox(height: 24),
                    ]),
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: _buildBottomNavigation(context, state),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          'assets/images/caremitra_logo.png',
          width: 54,
          height: 54,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) {
            return const Icon(
              Icons.health_and_safety_rounded,
              size: 48,
              color: HomeScreen.primaryBlue,
            );
          },
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CareMitra',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: HomeScreen.primaryBlue,
                ),
              ),
              Text(
                'Care Today for a Better Tomorrow',
                style: TextStyle(
                  fontSize: 10,
                  color: Color(0xFF526579),
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            context.push('/notifications');
          },
          icon: const Icon(
            Icons.notifications_none_rounded,
            size: 28,
          ),
          color: HomeScreen.primaryBlue,
          tooltip: 'Notifications',
        ),
        IconButton(
          onPressed: () {
            context.push('/login');
          },
          icon: const Icon(
            Icons.person,
            size: 28,
          ),
          color: HomeScreen.primaryBlue,
          tooltip: 'Login',
        ),
      ],
    );
  }

  Widget _buildSearch(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Find the care your family deserves 💙',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xFF203247),
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          onChanged: (value) {
            context.read<HomeBloc>().add(
              HomeSearchChanged(value),
            );
          },
          decoration: InputDecoration(
            hintText: 'Search kids, elder, pet care...',
            prefixIcon: const Icon(Icons.search_rounded),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Color(0xFFE2EAF2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Color(0xFFE2EAF2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: HomeScreen.primaryBlue,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPromoBanner(BuildContext context) {
    return Container(
      height: 190,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFE0F3FF),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/banners/home_care_banner.png',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return const SizedBox.shrink();
            },
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  const Color(0xFF0878D1).withValues(alpha: 0.93),
                  const Color(0xFF0878D1).withValues(alpha: 0.60),
                  Colors.transparent,
                ],
                stops: const [0, 0.48, 1],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: SizedBox(
              width: 210,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Trusted Home Care\nfor Happier Families',
                    style: TextStyle(
                      fontSize: 21,
                      height: 1.2,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () {
                      context.push('/services');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: HomeScreen.primaryBlue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 11,
                      ),
                    ),
                    child: const Text('Book Care Now'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Our Care Services',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF203247),
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            context.push('/services');
          },
          child: const Text('View All'),
        ),
      ],
    );
  }


  Widget _buildServiceGrid(
      BuildContext context,
      HomeState state,
      ) {
    final services = state.filteredServices;

    if (services.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(28),
        child: Center(
          child: Text(
            'No services found. Try another search.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        mainAxisExtent: 230,
      ),
      itemBuilder: (context, index) {
        final service = services[index];

        return ServiceCard(
          service: service,
          onTap: () {
            context.push(
              '/services/${service.id}',
              extra: service,
            );
          },
        );
      },
    );
  }


  Widget _buildWhyChooseSection() {
    const items = [
      (Icons.verified_user_rounded, 'Verified', 'Caregivers'),
      (Icons.payments_rounded, 'Clear', 'Pricing'),
      (Icons.calendar_month_rounded, 'Flexible', 'Booking'),
      (Icons.favorite_rounded, 'Care with', 'Compassion'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Why Choose CareMitra?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF203247),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: items.map((item) {
            return Expanded(
              child: Column(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F5E8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      item.$1,
                      color: HomeScreen.primaryGreen,
                      size: 25,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.$2,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    item.$3,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF526579),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBottomNavigation(
      BuildContext context,
      HomeState state,
      ) {
    return NavigationBar(
      selectedIndex: state.selectedTab,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFDDEEFF),
      onDestinationSelected: (index) {
        context.read<HomeBloc>().add(HomeTabChanged(index));

        switch (index) {
          case 0:
            context.go('/home');
            break;
          case 1:
            context.push('/my-bookings');
            break;
          case 2:
            context.push('/favorites');
            break;
          case 3:
            context.push('/profile');
            break;
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.calendar_month_outlined),
          label: 'Bookings',
        ),
        NavigationDestination(
          icon: Icon(Icons.favorite_border_rounded),
          label: 'Favorites',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline_rounded),
          label: 'Profile',
        ),
      ],
    );
  }
}