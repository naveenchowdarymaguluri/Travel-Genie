
// ------------------ FILE: lib/services/booking_service.dart ------------------

// Booking stubs. Integrate with Amadeus / Skyscanner / OTA partner APIs.

class BookingService {
  static Future<Map<String, dynamic>> searchFlights(String from, String to, DateTime depart) async {
    await Future.delayed(Duration(milliseconds: 400));
    return {'provider': 'MockAir', 'price': 4500, 'currency': 'INR', 'flight': 'MA123'};
  }

  static Future<Map<String, dynamic>> searchHotels(String city, DateTime checkin, int nights) async {
    await Future.delayed(Duration(milliseconds: 400));
    return {'provider': 'MockStay', 'pricePerNight': 1500};
  }
}
