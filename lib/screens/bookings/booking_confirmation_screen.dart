import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'booking_store.dart';



class BookingConfirmationScreen extends StatefulWidget {
  final Map<String, dynamic> booking;

  const BookingConfirmationScreen({
    super.key,
    required this.booking,
  });

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState
    extends State<BookingConfirmationScreen> {
  static const Color primaryColor = Color(0xFF0878D1);

  late final String bookingId;

  @override
  void initState() {
    super.initState();

    bookingId = widget.booking['bookingId']?.toString() ??
        'CM${DateTime.now().millisecondsSinceEpoch}';

    final booking = {
      ...widget.booking,
      'bookingId': bookingId,
      'status': 'Upcoming',
    };

    // Save in local memory so My Bookings can display it.
    BookingStore.addBooking(booking);
  }

  @override
  Widget build(BuildContext context) {
    final caregiver = widget.booking['caregiver'];

    final caregiverName = caregiver is Map
        ? caregiver['name']?.toString() ?? 'Caregiver'
        : 'Caregiver';

    final date = widget.booking['date'];
    final time = widget.booking['time']?.toString() ?? '-';
    final address = widget.booking['address']?.toString() ?? '-';
    final hours = widget.booking['hours'] ?? 1;
    final total = widget.booking['total'] ?? 0;

    String formattedDate;

    if (date is DateTime) {
      formattedDate =
      '${date.day}/${date.month}/${date.year}';
    } else {
      formattedDate = date?.toString() ?? '-';
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Booking Confirmation'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFFE0F5E8),
              child: Icon(
                Icons.check_circle,
                color: Color(0xFF219653),
                size: 60,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Booking Confirmed!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your care booking has been created.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Booking Details',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 28),
                  _detailRow('Booking ID', bookingId),
                  _detailRow('Caregiver', caregiverName),
                  _detailRow('Date', formattedDate),
                  _detailRow('Time', time),
                  _detailRow('Duration', '$hours hours'),
                  _detailRow('Address', address),
                  const Divider(height: 28),
                  _detailRow(
                    'Estimated Total',
                    '₹${total is num ? total.toStringAsFixed(0) : total}',
                    highlight: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  context.go('/my-bookings');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'View My Bookings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => context.go('/home'),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(
      String label,
      String value, {
        bool highlight = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(color: Colors.black54),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: highlight ? primaryColor : Colors.black87,
                fontSize: highlight ? 17 : 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}