
// ------------------ FILE: lib/services/itinerary_service.dart ------------------

import 'dart:math';
import 'dart:async';
import '../models/itinerary_model.dart';

class TripRequest {
  final String destination;
  final int days;
  final int budget;
  final String interest;
  TripRequest({required this.destination, required this.days, required this.budget, required this.interest});
}

class ItineraryService {
  static Future<Itinerary> generateItinerary(TripRequest req) async {
    // Simulate network / AI latency
    await Future.delayed(Duration(seconds: 1));

    // In production: call AI service (Vertex AI / Gemini) and Maps/Bookings APIs.
    return _SimulatedEngine.generateItinerary(req);
  }

  static Activity suggestAlternative(Activity a) => _SimulatedEngine.suggestAlternative(a);
}

// Local simulated engine (replace with real APIs later)
class _SimulatedEngine {
  static final _rng = Random();

  static final _samplePOIs = <Activity>[
    Activity(title: 'Charminar', time: '10:00 AM', venue: 'Old City', estimatedCost: 0, latitude: 17.3616, longitude: 78.4747),
    Activity(title: 'Golconda Fort', time: '9:00 AM', venue: 'Golconda', estimatedCost: 100, latitude: 17.3833, longitude: 78.4011),
    Activity(title: 'Laad Bazaar', time: '3:00 PM', venue: 'Near Charminar', estimatedCost: 200, latitude: 17.3610, longitude: 78.4740),
    Activity(title: 'Hussain Sagar', time: '5:00 PM', venue: 'Necklace Road', estimatedCost: 150, latitude: 17.4239, longitude: 78.4738),
    Activity(title: 'Ramoji Film City', time: '8:00 AM', venue: 'Ramoji', estimatedCost: 1200, latitude: 17.2540, longitude: 78.6540),
    Activity(title: 'Hyderabadi Biryani (Restaurant)', time: '8:00 PM', venue: 'Banjara Hills', estimatedCost: 400, latitude: 17.4211, longitude: 78.4486),
  ];

  static Itinerary generateItinerary(TripRequest req) {
    // Select POIs based on interest and days
    final int count = min(_samplePOIs.length, req.days * 3);
    final selected = List<Activity>.from(_samplePOIs)..shuffle(_rng);
    final list = selected.take(count).toList();

    // Budget-aware: scale down expensive activities if over budget
    int est = list.fold(0, (p, a) => p + a.estimatedCost) + req.days * 800; // misc
    if (est > req.budget) {
      list.sort((a, b) => a.estimatedCost.compareTo(b.estimatedCost));
      while (est > req.budget && list.isNotEmpty) {
        est -= list.removeLast().estimatedCost;
      }
    }

    // Distribute into days
    final perDay = (list.length / req.days).ceil();
    final dayPlans = <DayPlan>[];
    for (var i = 0; i < req.days; i++) {
      final slice = list.skip(i * perDay).take(perDay).toList();
      final acts = <Activity>[];
      int hour = 9;
      for (var a in slice) {
        acts.add(Activity(title: a.title, time: '${hour}:00', venue: a.venue, estimatedCost: a.estimatedCost, latitude: a.latitude, longitude: a.longitude));
        hour += 3;
      }
      dayPlans.add(DayPlan(day: i + 1, activities: acts));
    }

    return Itinerary(destination: req.destination, days: req.days, interest: req.interest, estimatedCost: est, dayPlans: dayPlans);
  }

  static Activity suggestAlternative(Activity a) {
    return _samplePOIs.where((p) => p.title != a.title).reduce((v, e) => v.estimatedCost < e.estimatedCost ? v : e);
  }
}
