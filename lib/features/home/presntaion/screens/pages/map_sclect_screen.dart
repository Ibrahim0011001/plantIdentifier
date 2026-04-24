/*
import 'package:flutter/material.dart';

class MapSelectScreen extends StatefulWidget {
  const MapSelectScreen({super.key});

  @override
  State<MapSelectScreen> createState() => _MapSelectScreenState();
}

class _MapSelectScreenState extends State<MapSelectScreen> {
  Offset? _pinOffset; // pixel offset inside the map container
  double? _lat;
  double? _lng;

  void _onMapTap(BuildContext context, TapUpDetails details, RenderBox box) {
    final local = box.globalToLocal(details.globalPosition);
    setState(() {
      _pinOffset = local;
      // Map the tapped position to fake lat/lng:
      // We'll map x->lng in range (31.0 .. 31.8) and y->lat in range (30.0 .. 30.8)
      final size = box.size;
      final dx = (local.dx / size.width).clamp(0.0, 1.0);
      final dy = (local.dy / size.height).clamp(0.0, 1.0);
      _lng = 31.0 + dx * 0.8;
      _lat = 30.0 + (1 - dy) * 0.8; // invert y so top is higher lat
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Location"),
        backgroundColor: Colors.green[700],
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: const Text(
              'Tap on the map to place a pin where you found the plant. Then Save.',
              style: TextStyle(fontSize: 15),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: LayoutBuilder(builder: (context, constraints) {
                return GestureDetector(
                  onTapUp: (details) {
                    final box = context.findRenderObject() as RenderBox;
                    _onMapTap(context, details, box);
                  },
                  child: Stack(
                    children: [
                      // Simulated map background
                      Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.green[100]!, Colors.green[50]!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Icon(Icons.map, size: 100, color: Colors.green),
                        ),
                      ),

                      // Pin
                      if (_pinOffset != null)
                        Positioned(
                          left: _pinOffset!.dx - 24, // center the icon
                          top: _pinOffset!.dy - 48,
                          child: const Icon(Icons.location_pin, size: 48, color: Colors.red),
                        ),

                      // top-right info
                      Positioned(
                        right: 12,
                        top: 12,
                        child: Card(
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Selected'),
                                const SizedBox(height: 6),
                                Text(_lat != null ? 'Lat: ${_lat!.toStringAsFixed(6)}' : 'Lat: —'),
                                Text(_lng != null ? 'Lng: ${_lng!.toStringAsFixed(6)}' : 'Lng: —'),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context); // cancel - returns null
                    },
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: (_lat != null && _lng != null)
                        ? () {
                            // Return the fake coordinates to the previous screen
                            Navigator.pop(context, {'lat': _lat!, 'lng': _lng!});
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                    ),
                    child: const Text('Save Location'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';

class MapSelectScreen extends StatelessWidget {
  const MapSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Location"), backgroundColor: Colors.green[700]),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context, {"lat": 30.033333, "lng": 31.233334}); // Cairo example
          },
          child: const Text("Pick This Location"),
        ),
      ),
    );
  }
}