import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';



class ServiceListingScreen extends StatefulWidget {
  final String categoryName;

  const ServiceListingScreen({super.key, this.categoryName = 'Kids Care'});

  @override
  State<ServiceListingScreen> createState() => _ServiceListingScreenState();
}

class _ServiceListingScreenState extends State<ServiceListingScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedFilter = 'All';
  String _searchQuery = '';

  final Set<String> _favoriteIds = {};

  static const Color primaryColor = Color(0xFF0878D1);
  static const Color backgroundColor = Color(0xFFF5F8FC);
  static const Color textColor = Color(0xFF183153);
  static const Color greenColor = Color(0xFF20A464);

  // Temporary sample data. Replace with API data later.
  final List<Map<String, dynamic>> _caregivers = [
    {
      'id': '1',
      'name': 'Priya Sharma',
      'experience': 5,
      'rating': 4.8,
      'reviews': 120,
      'price': 350,
      'location': 'Visakhapatnam',
      'available': true,
      'verified': true,
      'skills': ['Child Care', 'Play & Learning'],
      'color': const Color(0xFFFFE8ED),
      'initial': 'P',
    },
    {
      'id': '2',
      'name': 'Anitha Reddy',
      'experience': 3,
      'rating': 4.6,
      'reviews': 89,
      'price': 300,
      'location': 'Visakhapatnam',
      'available': true,
      'verified': true,
      'skills': ['Child Care', 'Homework Support'],
      'color': const Color(0xFFE5F5EA),
      'initial': 'A',
    },
    {
      'id': '3',
      'name': 'Neha Verma',
      'experience': 4,
      'rating': 4.7,
      'reviews': 86,
      'price': 280,
      'location': 'Visakhapatnam',
      'available': false,
      'verified': true,
      'skills': ['Infant Care', 'Creative Activities'],
      'color': const Color(0xFFFFF0D9),
      'initial': 'N',
    },
    {
      'id': '4',
      'name': 'Sneha Rao',
      'experience': 6,
      'rating': 4.9,
      'reviews': 150,
      'price': 400,
      'location': 'Visakhapatnam',
      'available': true,
      'verified': true,
      'skills': ['Child Care', 'Special Care'],
      'color': const Color(0xFFE3F2FF),
      'initial': 'S',
    },
  ];

  List<Map<String, dynamic>> get _filteredCaregivers {
    final query = _searchQuery.trim().toLowerCase();

    final results = _caregivers.where((caregiver) {
      final matchesSearch =
          caregiver['name'].toString().toLowerCase().contains(query) ||
          (caregiver['skills'] as List<String>).any(
            (skill) => skill.toLowerCase().contains(query),
          );

      bool matchesFilter = true;

      switch (_selectedFilter) {
        case 'Top Rated':
          matchesFilter = caregiver['rating'] >= 4.8;
          break;
        case 'Available':
          matchesFilter = caregiver['available'] == true;
          break;
        case 'Verified':
          matchesFilter = caregiver['verified'] == true;
          break;
        case 'All':
          matchesFilter = true;
          break;
      }

      return matchesSearch && matchesFilter;
    }).toList();

    if (_selectedFilter == 'Top Rated') {
      results.sort(
        (a, b) => (b['rating'] as num).compareTo(a['rating'] as num),
      );
    }

    return results;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }


  void _showProfile(Map<String, dynamic> caregiver) {
    context.push(
      '/caregiver-details',
      extra: caregiver,
    );
  }


  @override
  Widget build(BuildContext context) {
    final caregivers = _filteredCaregivers;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _buildCategoryBanner()),
                  SliverToBoxAdapter(child: _buildSearchField()),
                  SliverToBoxAdapter(child: _buildFilters()),
                  SliverToBoxAdapter(
                    child: _buildResultsHeader(caregivers.length),
                  ),
                  if (caregivers.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _buildEmptyState(),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: _buildCaregiverCard(caregivers[index]),
                          );
                        }, childCount: caregivers.length),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          _iconButton(
            icon: Icons.arrow_back_rounded,
            onTap: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.categoryName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'Find the right care for your family',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          _iconButton(
            icon: Icons.favorite_border_rounded,
            onTap: () {
              setState(() {
                _selectedFilter = 'All';
              });
              _showMessage('Tap the heart on a caregiver to save them.');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE5F3FF), Color(0xFFE9F8F0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Care you can trust',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Experienced caregivers for your loved ones.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Color(0xFF53677F),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: const [
                    Icon(Icons.verified_rounded, color: greenColor, size: 17),
                    SizedBox(width: 5),
                    Text(
                      'Verified professionals',
                      style: TextStyle(
                        color: greenColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            height: 86,
            width: 86,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.8),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.volunteer_activism_rounded,
              color: primaryColor,
              size: 46,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.025),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (value) {
            setState(() {
              _searchQuery = value;
            });
          },
          decoration: InputDecoration(
            hintText: 'Search caregivers or skills...',
            hintStyle: const TextStyle(fontSize: 13, color: Colors.black45),
            prefixIcon: const Icon(Icons.search_rounded, color: primaryColor),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _searchQuery = '';
                      });
                    },
                    icon: const Icon(Icons.close_rounded),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    const filters = ['All', 'Top Rated', 'Available', 'Verified'];

    return SizedBox(
      height: 62,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final selected = filter == _selectedFilter;

          return InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: () {
              setState(() {
                _selectedFilter = filter;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: selected ? primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: selected ? primaryColor : const Color(0xFFE2E8F0),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (filter == 'Top Rated')
                    Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: selected ? Colors.white : Colors.amber[700],
                    ),
                  if (filter == 'Available')
                    Icon(
                      Icons.check_circle_outline_rounded,
                      size: 16,
                      color: selected ? Colors.white : greenColor,
                    ),
                  if (filter == 'Verified')
                    Icon(
                      Icons.verified_outlined,
                      size: 16,
                      color: selected ? Colors.white : primaryColor,
                    ),
                  if (filter != 'All') const SizedBox(width: 5),
                  Center(
                    child: Text(
                      filter,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: selected ? Colors.white : textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResultsHeader(int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '$count Caregivers Found',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: textColor,
              ),
            ),
          ),
          const Icon(Icons.sort_rounded, color: primaryColor, size: 18),
          const SizedBox(width: 4),
          const Text(
            'Recommended',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaregiverCard(Map<String, dynamic> caregiver) {
    final id = caregiver['id'] as String;
    final isFavorite = _favoriteIds.contains(id);
    final available = caregiver['available'] as bool;
    final skills = caregiver['skills'] as List<String>;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEAF0F6)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF183153).withValues(alpha: 0.035),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 88,
                width: 80,
                decoration: BoxDecoration(
                  color: caregiver['color'] as Color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.person_rounded,
                      size: 58,
                      color: primaryColor.withValues(alpha: 0.65),
                    ),
                    Positioned(
                      bottom: 7,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          caregiver['initial'] as String,
                          style: const TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w800,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            caregiver['name'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: textColor,
                            ),
                          ),
                        ),
                        IconButton(
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            setState(() {
                              if (isFavorite) {
                                _favoriteIds.remove(id);
                              } else {
                                _favoriteIds.add(id);
                              }
                            });
                          },
                          icon: Icon(
                            isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: isFavorite
                                ? Colors.redAccent
                                : const Color(0xFF8292A8),
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFB400),
                          size: 18,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '${caregiver['rating']}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '(${caregiver['reviews']} reviews)',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      '${caregiver['experience']}+ years experience',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF53677F),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: primaryColor,
                          size: 15,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            caregiver['location'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (caregiver['verified'] == true)
                _buildTag(
                  icon: Icons.verified_rounded,
                  label: 'Verified',
                  color: greenColor,
                ),
              const SizedBox(width: 6),
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 5,
                  children: skills.take(2).map((skill) {
                    return _buildSkillTag(skill);
                  }).toList(),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 13),
            child: Divider(height: 1, color: Color(0xFFEDF1F6)),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${caregiver['price']}',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        color: textColor,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 3, left: 3),
                      child: Text(
                        '/hour',
                        style: TextStyle(fontSize: 11, color: Colors.black54),
                      ),
                    ),
                  ],
                ),
              ),
              _buildAvailabilityTag(available),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _showProfile(caregiver),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primaryColor,
                    side: const BorderSide(color: Color(0xFFB7D9F6)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'View Profile',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: available
                      ? () {

                    context.push(
                      '/booking',
                      extra: caregiver,
                    );
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    disabledBackgroundColor: const Color(0xFFE3E8EF),
                    foregroundColor: Colors.white,
                    disabledForegroundColor: Colors.black45,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'Book Now',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTag({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillTag(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F6FC),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        skill,
        style: const TextStyle(
          fontSize: 10,
          color: Color(0xFF53677F),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildAvailabilityTag(bool available) {
    final color = available ? greenColor : Colors.redAccent;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            available ? Icons.check_circle_rounded : Icons.schedule_rounded,
            color: color,
            size: 14,
          ),
          const SizedBox(width: 5),
          Text(
            available ? 'Available' : 'Busy',
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 90,
              width: 90,
              decoration: const BoxDecoration(
                color: Color(0xFFE5F3FF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_search_rounded,
                color: primaryColor,
                size: 45,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'No caregivers found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Try changing your search or selecting another filter.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 18),
            OutlinedButton(
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _searchQuery = '';
                  _selectedFilter = 'All';
                });
              },
              child: const Text('Clear Filters'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconButton({required IconData icon, required VoidCallback onTap}) {
    return Material(
      color: const Color(0xFFF1F6FC),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 42,
          width: 42,
          child: Icon(icon, color: textColor, size: 22),
        ),
      ),
    );
  }



  void _showBookingMessage(Map<String, dynamic> caregiver) {
    _showMessage(
      'UI demo: booking ${caregiver['name']}. '
      'Booking functionality will be added later.',
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }
}
