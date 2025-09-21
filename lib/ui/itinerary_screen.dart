// ------------------ FILE: lib/ui/itinerary_screen.dart ------------------

import 'package:flutter/material.dart';
import 'package:travelgenie/models/itinerary_model.dart';
import '../services/itinerary_service.dart';
import '../utils/export_utils.dart';

class ItineraryScreen extends StatelessWidget {
  final Itinerary itinerary;
  ItineraryScreen({required this.itinerary});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${itinerary.destination} • ${itinerary.days} days'),
        actions: [
          IconButton(
            icon: Icon(Icons.download),
            onPressed: () async {
              final path = await ExportUtils.exportItineraryAsJson(itinerary);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Exported to $path')));
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            Card(
              child: ListTile(
                title: Text('Estimated Cost: ₹${itinerary.estimatedCost}'),
                subtitle: Text('Interest: ${itinerary.interest}'),
              ),
            ),
            SizedBox(height: 8),
            ...itinerary.dayPlans.map((d) => ExpansionTile(
                  title: Text('Day ${d.day}'),
                  children: d.activities
                      .map((a) => ListTile(
                            title: Text(a.title),
                            subtitle: Text('${a.time} · ${a.venue} · ₹${a.estimatedCost}'),
                            trailing: IconButton(
                              icon: Icon(Icons.swap_horiz),
                              tooltip: 'Suggest alternative',
                              onPressed: () {
                                final alt = ItineraryService.suggestAlternative(a);
                                showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                          title: Text('Alternative Suggestion'),
                                          content: Text('${alt.title} at ${alt.venue} (₹${alt.estimatedCost})'),
                                          actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close'))],
                                        ));
                              },
                            ),
                          ))
                      .toList(),
                ))
          ],
        ),
      ),
    );
  }
}


