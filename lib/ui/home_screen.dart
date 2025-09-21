// ------------------ FILE: lib/ui/home_screen.dart ------------------

import 'package:flutter/material.dart';
import '../services/itinerary_service.dart';
import 'itinerary_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _destinationCtrl = TextEditingController(text: 'Hyderabad');
  final _daysCtrl = TextEditingController(text: '3');
  final _budgetCtrl = TextEditingController(text: '20000');
  String _interest = 'Food & Heritage';
  bool _loading = false;

  final _interests = [
    'Food & Heritage',
    'Adventure',
    'Relaxation',
    'Shopping',
    'Family',
  ];

  @override
  void dispose() {
    _destinationCtrl.dispose();
    _daysCtrl.dispose();
    _budgetCtrl.dispose();
    super.dispose();
  }

  Future<void> _onGenerate() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final req = TripRequest(
      destination: _destinationCtrl.text.trim(),
      days: int.tryParse(_daysCtrl.text) ?? 3,
      budget: int.tryParse(_budgetCtrl.text) ?? 20000,
      interest: _interest,
    );

    // Generate using service (local simulation or integrate Vertex AI)
    final itinerary = await ItineraryService.generateItinerary(req);

    setState(() => _loading = false);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ItineraryScreen(itinerary: itinerary)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Travel Genie — Plan Your Trip')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Destination', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                TextFormField(
                  controller: _destinationCtrl,
                  decoration: InputDecoration(border: OutlineInputBorder(), hintText: 'City name'),
                  validator: (v) => (v == null || v.isEmpty) ? 'Enter a destination' : null,
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Days', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          TextFormField(
                            controller: _daysCtrl,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(border: OutlineInputBorder()),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Budget (₹)', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          TextFormField(
                            controller: _budgetCtrl,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(border: OutlineInputBorder()),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _interest,
                  items: _interests.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
                  onChanged: (v) => setState(() => _interest = v ?? _interest),
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: _loading ? SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : Icon(Icons.auto_mode),
                    label: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14.0),
                      child: Text('Generate Itinerary'),
                    ),
                    onPressed: _loading ? null : _onGenerate,
                  ),
                ),
                SizedBox(height: 12),
                Text('Tip: Use clear preferences (e.g., food, heritage) for better personalization.'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

