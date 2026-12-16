import 'package:flutter/material.dart';

import 'booking_store.dart';



class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() =>
      _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  static const Color primaryColor = Color(0xFF0878D1);

  int selectedTab = 0;

  List<Map<String, dynamic>> get allBookings =>
      BookingStore.bookings;

  List<Map<String, dynamic>> get filteredBookings {
    if (selectedTab == 0) {
      return allBookings
          .where(
            (booking) =>
        (booking['status'] ?? 'Upcoming') == 'Upcoming',
      )
          .toList();
    }

    return allBookings
        .where(
          (booking) =>
      (booking['status'] ?? 'Upcoming') != 'Upcoming',
    )
        .toList();
  }

  String _caregiverName(Map<String, dynamic> booking) {
    final caregiver = booking['caregiver'];

    if (caregiver is Map) {
      return caregiver['name']?.toString() ?? 'Caregiver';
    }

    return booking['caregiverName']?.toString() ?? 'Caregiver';
  }

  String _formatDate(dynamic value) {
    if (value is DateTime) {
      return '${value.day}/${value.month}/${value.year}';
    }

    return value?.toString() ?? '-';
  }

  Future<void> _rescheduleBooking(
      Map<String, dynamic> booking,
      ) async {
    final now = DateTime.now();
    final existingDate = booking['date'];

    DateTime selectedDate = existingDate is DateTime
        ? existingDate
        : DateTime(now.year, now.month, now.day);

    if (selectedDate.isBefore(
      DateTime(now.year, now.month, now.day),
    )) {
      selectedDate = DateTime(now.year, now.month, now.day);
    }

    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 90)),
    );

    if (date == null || !mounted) return;

    const timeSlots = [
      '08:00 AM',
      '10:00 AM',
      '12:00 PM',
      '02:00 PM',
      '04:00 PM',
      '06:00 PM',
    ];

    String selectedTime =
        booking['time']?.toString() ?? timeSlots.first;

    if (!timeSlots.contains(selectedTime)) {
      selectedTime = timeSlots.first;
    }

    final time = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        String temporaryTime = selectedTime;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select New Time'),
              content: DropdownButtonFormField<String>(
                value: temporaryTime,
                isExpanded: true,
                items: timeSlots.map((slot) {
                  return DropdownMenuItem(
                    value: slot,
                    child: Text(slot),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setDialogState(() {
                      temporaryTime = value;
                    });
                  }
                },
              ),
              actions: [
                TextButton(
                  onPressed: () =>
                      Navigator.pop(dialogContext),
                  child: const Text('Back'),
                ),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.pop(dialogContext, temporaryTime),
                  child: const Text('Confirm'),
                ),
              ],
            );
          },
        );
      },
    );

    if (time == null || !mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirm Reschedule'),
        content: Text(
          'Change the booking to '
              '${_formatDate(date)} at $time?',
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, false),
            child: const Text('Go Back'),
          ),
          ElevatedButton(
            onPressed: () =>
                Navigator.pop(dialogContext, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final updatedBooking = <String, dynamic>{
      ...booking,
      'date': date,
      'time': time,
      'status': 'Upcoming',
    };

    BookingStore.updateBooking(
      booking['bookingId'].toString(),
      updatedBooking,
    );

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Booking rescheduled successfully'),
      ),
    );
  }

  Future<void> _cancelBooking(
      Map<String, dynamic> booking,
      ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.warning_amber_rounded,
          color: Colors.red,
          size: 40,
        ),
        title: const Text('Cancel Booking?'),
        content: const Text(
          'Are you sure you want to cancel this booking?',
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, false),
            child: const Text('Keep Booking'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () =>
                Navigator.pop(dialogContext, true),
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final updatedBooking = <String, dynamic>{
      ...booking,
      'status': 'Cancelled',
    };

    BookingStore.updateBooking(
      booking['bookingId'].toString(),
      updatedBooking,
    );

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Booking cancelled successfully'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookings = filteredBookings;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        title: const Text('My Bookings'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  _tabButton('Upcoming', 0),
                  _tabButton('Past / Cancelled', 1),
                ],
              ),
            ),
          ),
          Expanded(
            child: bookings.isEmpty
                ? _emptyState()
                : ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              itemCount: bookings.length,
              itemBuilder: (context, index) {
                return _bookingCard(bookings[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    final isSelected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => selectedTab = index);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: isSelected
                ? primaryColor
                : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _bookingCard(Map<String, dynamic> booking) {
    final status =
        booking['status']?.toString() ?? 'Upcoming';

    final isUpcoming = status == 'Upcoming';

    final address =
        booking['address']?.toString() ?? 'Address not provided';

    final total = booking['total'] ?? 0;

    final totalText = total is num
        ? total.toStringAsFixed(0)
        : total.toString();

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 25,
                  backgroundColor: Color(0xFFE4F2FF),
                  child: Icon(
                    Icons.person,
                    color: primaryColor,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        _caregiverName(booking),
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Booking ID: ${booking['bookingId'] ?? '-'}',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                _statusBadge(status),
              ],
            ),
            const Divider(height: 28),
            _infoRow(
              Icons.calendar_month,
              _formatDate(booking['date']),
            ),
            const SizedBox(height: 10),
            _infoRow(
              Icons.access_time,
              booking['time']?.toString() ?? '-',
            ),
            const SizedBox(height: 10),
            _infoRow(
              Icons.location_on_outlined,
              address,
            ),
            const SizedBox(height: 10),
            _infoRow(
              Icons.currency_rupee,
              '₹$totalText',
            ),
            if (isUpcoming) ...[
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          _rescheduleBooking(booking),
                      child: const Text('Reschedule'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () =>
                          _cancelBooking(booking),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Cancel Booking'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(String status) {
    final cancelled = status == 'Cancelled';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: cancelled
            ? Colors.red.shade50
            : Colors.green.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: cancelled
              ? Colors.red.shade700
              : Colors.green.shade700,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: primaryColor,
          size: 19,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.calendar_month_outlined,
              size: 70,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              selectedTab == 0
                  ? 'No upcoming bookings'
                  : 'No past or cancelled bookings',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your bookings will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}