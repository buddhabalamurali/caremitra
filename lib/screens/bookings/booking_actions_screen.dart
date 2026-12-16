import 'package:flutter/material.dart';

class BookingActionsScreen extends StatefulWidget {
  final Map<String, dynamic> booking;

  const BookingActionsScreen({super.key, required this.booking});

  @override
  State<BookingActionsScreen> createState() => _BookingActionsScreenState();
}

class _BookingActionsScreenState extends State<BookingActionsScreen> {
  static const Color primaryColor = Color(0xFF0878D1);

  late DateTime selectedDate;
  String? selectedTime;

  bool isCancelled = false;
  bool isRescheduled = false;

  final List<String> timeSlots = [
    '08:00 AM',
    '10:00 AM',
    '12:00 PM',
    '02:00 PM',
    '04:00 PM',
    '06:00 PM',
  ];

  @override
  void initState() {
    super.initState();

    final existingDate = widget.booking['date'];

    selectedDate = existingDate is DateTime ? existingDate : DateTime.now();

    selectedTime = widget.booking['time']?.toString();
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();

    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate.isBefore(DateTime(now.year, now.month, now.day))
          ? DateTime(now.year, now.month, now.day)
          : selectedDate,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 90)),
    );

    if (date != null && mounted) {
      setState(() {
        selectedDate = date;
        isRescheduled = true;
      });
    }
  }

  Future<void> _rescheduleBooking() async {
    if (selectedTime == null) {
      _showMessage('Please select a time slot.');
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Reschedule'),
          content: Text(
            'Change your booking to '
            '${selectedDate.day}/'
            '${selectedDate.month}/'
            '${selectedDate.year} at $selectedTime?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Go Back'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      isRescheduled = true;
    });

    // Demo only: send this update to your backend
    // when the booking API is available.
    Navigator.pop(context, {
      'action': 'rescheduled',
      'booking': {
        ...widget.booking,
        'date': selectedDate,
        'time': selectedTime,
        'status': 'Upcoming',
      },
    });
  }

  Future<void> _cancelBooking() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.warning_amber_rounded,
            color: Colors.red,
            size: 42,
          ),
          title: const Text('Cancel Booking?'),
          content: const Text(
            'Are you sure you want to cancel this booking? '
            'This action cannot be undone in this demo.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Keep Booking'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Yes, Cancel'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      isCancelled = true;
    });

    // Demo only: persist the cancellation through your API
    // before updating the real booking status.
    Navigator.pop(context, {
      'action': 'cancelled',
      'booking': {...widget.booking, 'status': 'Cancelled'},
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final caregiverName =
        widget.booking['caregiverName']?.toString() ??
        widget.booking['name']?.toString() ??
        'Caregiver';

    final status = widget.booking['status']?.toString() ?? 'Upcoming';

    final isUpcoming = status.toLowerCase() == 'upcoming';

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        title: const Text('Manage Booking'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Color(0xFFE4F2FF),
                  child: Icon(Icons.person, color: primaryColor, size: 32),
                ),
                const SizedBox(height: 14),
                Text(
                  caregiverName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                _infoRow(
                  Icons.calendar_month,
                  '${selectedDate.day}/'
                  '${selectedDate.month}/'
                  '${selectedDate.year}',
                ),
                const SizedBox(height: 8),
                _infoRow(
                  Icons.access_time,
                  selectedTime ?? 'Time not selected',
                ),
                const SizedBox(height: 12),
                Chip(
                  label: Text(status),
                  backgroundColor: status.toLowerCase() == 'cancelled'
                      ? Colors.red.shade50
                      : Colors.green.shade50,
                  labelStyle: TextStyle(
                    color: status.toLowerCase() == 'cancelled'
                        ? Colors.red
                        : Colors.green.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (isUpcoming) ...[
            const Text(
              'Reschedule Booking',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _selectDate,
              icon: const Icon(Icons.calendar_month),
              label: Text(
                'Change Date: ${selectedDate.day}/'
                '${selectedDate.month}/'
                '${selectedDate.year}',
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                alignment: Alignment.centerLeft,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Select New Time',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: timeSlots.map((time) {
                return ChoiceChip(
                  label: Text(time),
                  selected: selectedTime == time,
                  onSelected: (_) {
                    setState(() {
                      selectedTime = time;
                      isRescheduled = true;
                    });
                  },
                  selectedColor: primaryColor,
                  labelStyle: TextStyle(
                    color: selectedTime == time ? Colors.white : Colors.black87,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _rescheduleBooking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Confirm Reschedule'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                onPressed: _cancelBooking,
                icon: const Icon(Icons.cancel_outlined, color: Colors.red),
                label: const Text(
                  'Cancel Booking',
                  style: TextStyle(color: Colors.red),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                ),
              ),
            ),
          ] else
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'This booking is no longer upcoming '
                  'and cannot be changed here.',
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 19, color: primaryColor),
        const SizedBox(width: 10),
        Expanded(child: Text(text)),
      ],
    );
  }
}
