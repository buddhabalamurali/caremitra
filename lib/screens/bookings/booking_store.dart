class BookingStore {
  BookingStore._();

  static final List<Map<String, dynamic>> _bookings = [];

  static List<Map<String, dynamic>> get bookings =>
      List.unmodifiable(_bookings);

  static void addBooking(Map<String, dynamic> booking) {
    final bookingId = booking['bookingId'];

    final exists = _bookings.any(
          (item) => item['bookingId'] == bookingId,
    );

    if (!exists) {
      _bookings.insert(0, Map<String, dynamic>.from(booking));
    }
  }

  static void updateBooking(
      String bookingId,
      Map<String, dynamic> updatedBooking,
      ) {
    final index = _bookings.indexWhere(
          (item) => item['bookingId'] == bookingId,
    );

    if (index != -1) {
      _bookings[index] = Map<String, dynamic>.from(updatedBooking);
    }
  }
}