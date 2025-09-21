
// ------------------ FILE: lib/models/itinerary_model.dart ------------------

class Itinerary {
  final String destination;
  final int days;
  final String interest;
  final int estimatedCost;
  final List<DayPlan> dayPlans;

  Itinerary({required this.destination, required this.days, required this.interest, required this.estimatedCost, required this.dayPlans});

  Map<String, dynamic> toJson() => {
        'destination': destination,
        'days': days,
        'interest': interest,
        'estimatedCost': estimatedCost,
        'dayPlans': dayPlans.map((d) => d.toJson()).toList(),
      };
}

class DayPlan {
  final int day;
  final List<Activity> activities;
  DayPlan({required this.day, required this.activities});

  Map<String, dynamic> toJson() => {
        'day': day,
        'activities': activities.map((a) => a.toJson()).toList(),
      };
}

class Activity {
  final String title;
  final String time;
  final String venue;
  final int estimatedCost;
  final double latitude;
  final double longitude;

  Activity({required this.title, required this.time, required this.venue, required this.estimatedCost, this.latitude = 0.0, this.longitude = 0.0});

  Map<String, dynamic> toJson() => {
        'title': title,
        'time': time,
        'venue': venue,
        'estimatedCost': estimatedCost,
        'latitude': latitude,
        'longitude': longitude,
      };
}
