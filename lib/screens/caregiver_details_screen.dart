import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CaregiverDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> caregiver;

  const CaregiverDetailsScreen({super.key, required this.caregiver});

  @override
  State<CaregiverDetailsScreen> createState() => _CaregiverDetailsScreenState();
}

class _CaregiverDetailsScreenState extends State<CaregiverDetailsScreen> {
  static const Color primaryColor = Color(0xFF0878D1);
  static const Color greenColor = Color(0xFF20A464);
  static const Color textColor = Color(0xFF183153);
  static const Color backgroundColor = Color(0xFFF5F8FC);

  int selectedDay = 27;
  String selectedTime = '09:00 AM';
  bool isFavorite = false;

  final List<int> availableDays = [27, 28, 29, 30, 31];

  final List<String> timeSlots = [
    '09:00 AM',
    '11:00 AM',
    '01:00 PM',
    '03:00 PM',
    '05:00 PM',
    '07:00 PM',
  ];

  final List<Map<String, dynamic>> reviews = [
    {
      'name': 'Sravani',
      'rating': 5.0,
      'date': '12 Oct 2026',
      'comment': 'Very caring and responsible. My daughter loved her. Highly recommended!',
      'initial': 'S',
    },
    {
      'name': 'Lakshmi',
      'rating': 4.8,
      'date': '08 Oct 2026',
      'comment': 'Very professional and punctual. We were happy with the care provided.',
      'initial': 'L',
    },
  ];

  String get caregiverName =>
      widget.caregiver['name']?.toString() ?? 'Caregiver';

  int get experience => (widget.caregiver['experience'] as num?)?.toInt() ?? 0;

  double get rating => (widget.caregiver['rating'] as num?)?.toDouble() ?? 4.8;

  int get price => (widget.caregiver['price'] as num?)?.toInt() ?? 350;

  int get totalReviews => (widget.caregiver['reviews'] as num?)?.toInt() ?? 120;

  bool get isAvailable => widget.caregiver['available'] == true;

  List<String> get skills {
    final value = widget.caregiver['skills'];

    if (value is List) {
      return value.map((item) => item.toString()).toList();
    }

    return ['Personal Care', 'Daily Assistance'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildAppBar()),
            SliverToBoxAdapter(child: _buildProfileHeader()),
            SliverToBoxAdapter(child: _buildQuickInformation()),
            SliverToBoxAdapter(child: _buildAboutSection()),
            SliverToBoxAdapter(child: _buildSkillsSection()),
            SliverToBoxAdapter(child: _buildAvailabilitySection()),
            SliverToBoxAdapter(child: _buildReviewsSection()),
            const SliverToBoxAdapter(child: SizedBox(height: 110)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBookingBar(),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          _roundIconButton(
            icon: Icons.arrow_back_rounded,
            onTap: () => Navigator.maybePop(context),
          ),
          const Expanded(
            child: Text(
              'Caregiver Details',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: textColor,
              ),
            ),
          ),
          _roundIconButton(
            icon: isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            iconColor: isFavorite ? Colors.red : textColor,
            onTap: () {
              setState(() {
                isFavorite = !isFavorite;
              });

              _showMessage(
                isFavorite ? 'Added to favorites' : 'Removed from favorites',
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    final imageUrl = widget.caregiver['profileImageUrl']?.toString();

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 250,
                width: double.infinity,
                color: const Color(0xFFE2F1FF),
                child: imageUrl != null && imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            _buildProfilePlaceholder(),
                      )
                    : _buildProfilePlaceholder(),
              ),
              Positioned(
                right: 16,
                bottom: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.photo_camera_outlined,
                        color: Colors.white,
                        size: 15,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        caregiverName,
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          color: textColor,
                        ),
                      ),
                    ),
                    if (widget.caregiver['verified'] == true)
                      const Icon(
                        Icons.verified_rounded,
                        color: primaryColor,
                        size: 23,
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB400),
                      size: 21,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      rating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: textColor,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '($totalReviews Reviews)',
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    _availabilityBadge(),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: primaryColor,
                      size: 18,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        widget.caregiver['location']?.toString() ??
                            'Location not specified',
                        style: const TextStyle(
                          fontSize: 13,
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
    );
  }

  Widget _buildProfilePlaceholder() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFD9EDFF), Color(0xFFE5F7EE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Container(
          height: 140,
          width: 140,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.person_rounded,
            color: primaryColor,
            size: 100,
          ),
        ),
      ),
    );
  }

  Widget _buildQuickInformation() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: _infoItem(
              icon: Icons.work_outline_rounded,
              value: '$experience+ Years',
              label: 'Experience',
            ),
          ),
          _verticalDivider(),
          Expanded(
            child: _infoItem(
              icon: Icons.star_outline_rounded,
              value: rating.toStringAsFixed(1),
              label: 'Rating',
            ),
          ),
          _verticalDivider(),
          Expanded(
            child: _infoItem(
              icon: Icons.currency_rupee_rounded,
              value: '₹$price/hr',
              label: 'Starting Rate',
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoItem({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F4FF),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: primaryColor, size: 23),
        ),
        const SizedBox(height: 10),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 10, color: Colors.black54),
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(height: 65, width: 1, color: const Color(0xFFEDF1F6));
  }

  Widget _buildAboutSection() {
    return _sectionCard(
      title: 'About Me',
      child: Text(
        widget.caregiver['about']?.toString() ??
            'I am an experienced caregiver dedicated to providing '
                'compassionate and reliable care. I focus on creating '
                'a safe, comfortable and supportive environment for '
                'every family I work with.',
        style: const TextStyle(
          fontSize: 13,
          height: 1.7,
          color: Color(0xFF64748B),
        ),
      ),
    );
  }

  Widget _buildSkillsSection() {
    final icons = [
      Icons.child_care_rounded,
      Icons.menu_book_rounded,
      Icons.restaurant_rounded,
      Icons.health_and_safety_rounded,
    ];

    final colors = [
      const Color(0xFFFFE8ED),
      const Color(0xFFE5F5EA),
      const Color(0xFFFFF0D9),
      const Color(0xFFE3F2FF),
    ];

    final iconColors = [
      const Color(0xFFE94F7B),
      greenColor,
      const Color(0xFFDA9420),
      primaryColor,
    ];

    return _sectionCard(
      title: 'Skills & Services',
      child: Wrap(
        spacing: 10,
        runSpacing: 14,
        children: List.generate(skills.length, (index) {
          return SizedBox(
            width: (MediaQuery.sizeOf(context).width - 86) / 2,
            child: Row(
              children: [
                Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    color: colors[index % colors.length],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icons[index % icons.length],
                    color: iconColors[index % iconColors.length],
                    size: 22,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    skills[index],
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildAvailabilitySection() {
    return _sectionCard(
      title: 'Availability',
      trailing: const Text(
        'October 2026',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: primaryColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(7, (index) {
              const weekdays = [
                'Mon',
                'Tue',
                'Wed',
                'Thu',
                'Fri',
                'Sat',
                'Sun',
              ];

              return Expanded(
                child: Center(
                  child: Text(
                    weekdays[index],
                    style: const TextStyle(fontSize: 10, color: Colors.black54),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(7, (index) {
              final day = 26 + index;
              final isSelected = selectedDay == day;
              final enabled = availableDays.contains(day);

              return Expanded(
                child: GestureDetector(
                  onTap: enabled
                      ? () {
                          setState(() {
                            selectedDay = day;
                          });
                        }
                      : null,
                  child: Center(
                    child: Container(
                      height: 36,
                      width: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? primaryColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$day',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: isSelected
                              ? Colors.white
                              : enabled
                              ? textColor
                              : Colors.black26,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 22),
          const Text(
            'Available Time Slots',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: timeSlots.map((time) {
              final selected = selectedTime == time;

              return GestureDetector(
                onTap: isAvailable
                    ? () {
                        setState(() {
                          selectedTime = time;
                        });
                      }
                    : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? primaryColor : const Color(0xFFF5F8FC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selected ? primaryColor : const Color(0xFFE3EAF2),
                    ),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : textColor,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          if (!isAvailable) ...[
            const SizedBox(height: 12),
            const Text(
              'This caregiver is currently marked as busy.',
              style: TextStyle(fontSize: 12, color: Colors.redAccent),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReviewsSection() {
    return _sectionCard(
      title: 'Reviews ($totalReviews)',
      trailing: TextButton(
        onPressed: () => _showMessage('All reviews will be added later.'),
        child: const Text(
          'See All',
          style: TextStyle(
            color: primaryColor,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      child: Column(
        children: reviews.map((review) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFD),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: const Color(0xFFE2F1FF),
                      child: Text(
                        review['initial'] as String,
                        style: const TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            review['name'] as String,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            review['date'] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.black45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB400),
                      size: 17,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      (review['rating'] as num).toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  review['comment'] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required Widget child,
    Widget? trailing,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: textColor,
                  ),
                ),
              ),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 17),
          child,
        ],
      ),
    );
  }

  Widget _availabilityBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: isAvailable ? const Color(0xFFE5F7EC) : const Color(0xFFFFE9E9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isAvailable ? Icons.check_circle_rounded : Icons.schedule_rounded,
            color: isAvailable ? greenColor : Colors.redAccent,
            size: 14,
          ),
          const SizedBox(width: 5),
          Text(
            isAvailable ? 'Available Now' : 'Currently Busy',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: isAvailable ? greenColor : Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _roundIconButton({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = textColor,
  }) {
    return Material(
      color: const Color(0xFFF1F6FC),
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: SizedBox(
          height: 42,
          width: 42,
          child: Icon(icon, color: iconColor, size: 21),
        ),
      ),
    );
  }

  Widget _buildBookingBar() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 13, 18, 13),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 15,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '₹$price',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: textColor,
                  ),
                ),
                const Text(
                  'per hour',
                  style: TextStyle(fontSize: 11, color: Colors.black54),
                ),
              ],
            ),
            const SizedBox(width: 20),

            Expanded(
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: isAvailable
                      ? () {
                    context.push(
                      '/booking',
                      extra: widget.caregiver,
                    );
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    disabledBackgroundColor: Colors.black12,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Book This Caregiver',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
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
