import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';

class PlantLocationMap extends StatefulWidget {
   final PlantResultModel result;
  final Function(PlantResultModel) onLocationSaved;
  final bool isAlreadySaved;

  const PlantLocationMap({
    super.key,
    required this.result,
    required this.onLocationSaved,
    this.isAlreadySaved = false, 
  });

  @override
  State<PlantLocationMap> createState() => _PlantLocationMapState();
}

class _PlantLocationMapState extends State<PlantLocationMap> {
  MapController? mapController;
  LatLng? currentLocation;
  String? currentAddress;
  bool isLoadingLocation = false;
  bool isMapExpanded = false;
  bool isLocationSaved = false;

  @override
  void initState() {
    super.initState();
    if (widget.result.location != null) {
      currentLocation = LatLng(
        widget.result.location!['latitude']!,
        widget.result.location!['longitude']!,
      );
      currentAddress = widget.result.location!['address'] as String?;
      isLocationSaved = true;
    } else {
      _getCurrentLocation();
    }
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      isLoadingLocation = true;
    });

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            isLoadingLocation = false;
          });
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        currentLocation = LatLng(position.latitude, position.longitude);
        isLoadingLocation = false;
      });

      await _getAddressFromLatLng(position.latitude, position.longitude);
      _animateToCurrentLocation();
      
    } catch (e) {
      print("Error getting location: $e");
      setState(() {
        isLoadingLocation = false;
      });
    }
  }

  Future<void> _getAddressFromLatLng(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        setState(() {
          currentAddress = "${place.street ?? ''}, ${place.locality ?? ''}, ${place.country ?? ''}";
        });
      }
    } catch (e) {
      print("Error getting address: $e");
    }
  }

  void _animateToCurrentLocation() {
    if (mapController != null && currentLocation != null) {
      mapController!.move(currentLocation!, 15.0);
    }
  }

void _saveLocation() {
    
    if (widget.isAlreadySaved) {
      print("⚠️ Already saved, cannot save location again");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Plant already saved!"),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    
    if (isLocationSaved) {
      print("⚠️ Location already saved for this session");
      return;
    }
    
    if (currentLocation != null && currentAddress != null) {
      final updatedResult = widget.result.copyWith(
        location: {
          'latitude': currentLocation!.latitude,
          'longitude': currentLocation!.longitude,
          'address': currentAddress!,
        },
      );
      
      setState(() {
        isLocationSaved = true;
      });
      
      widget.onLocationSaved(updatedResult);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(
                  Icons.location_on,
                  color: widget.result.poisonous ? Colors.red : Colors.green,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                         'Your Current Location',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (currentAddress != null)
                        Text(
                          currentAddress!,
                          style: const TextStyle(fontSize: 12),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(isMapExpanded ? Icons.compress : Icons.fullscreen),
                  onPressed: () {
                    setState(() {
                      isMapExpanded = !isMapExpanded;
                    });
                  },
                  tooltip: isMapExpanded ? "تصغير الخريطة" : "تكبير الخريطة",
                ),
              ],
            ),
          ),
          
          SizedBox(
            height: isMapExpanded ? 400 : 200,
            child: isLoadingLocation
                ? const Center(child: CircularProgressIndicator())
                : currentLocation == null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.location_off, size: 50, color: Colors.grey),
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: _getCurrentLocation,
                              child: const Text(" Try again "),
                            ),
                          ],
                        ),
                      )
                    : FlutterMap(
                        mapController: mapController,
                        options: MapOptions(
                          initialCenter: currentLocation!,
                          initialZoom: 15.0,
                          onTap: (tapPosition, point) {
                            setState(() {
                              currentLocation = point;
                            });
                            _getAddressFromLatLng(point.latitude, point.longitude);
                          },
                        ),
                        children: [
                          TileLayer(
                            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'com.test123.app',
                          ),
                          
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: currentLocation!,
                                width: 40,
                                height: 40,
                                child: Icon(
                                  Icons.location_on,
                                  size: 40,
                                  color: widget.result.poisonous ? Colors.red : Colors.green,
                                ),
                              ),
                            ],
                          ),
                          
                          RichAttributionWidget(
                            attributions: [
                              TextSourceAttribution(
                                'OpenStreetMap contributors',
                                onTap: () {
                                  // فتح الرابط في المتصفح
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
          ),
          
         if (!isLocationSaved && currentLocation != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border(
                 top: BorderSide(color: Colors.grey[300]!),
                ),
              ),
              child: ElevatedButton.icon(
                onPressed: _saveLocation,
                icon: const Icon(Icons.save),
                label:  Text(" Save Location",style: TextStyle(color:Theme.of(context).colorScheme.primary,),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: const Size(double.infinity, 40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          
          if (isLocationSaved)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
                border: Border(
                  top: BorderSide(color: Colors.green[200]!),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green[600], size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Location saved successfully!',
                    style: TextStyle(color: Colors.green[700]),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    mapController?.dispose();
    super.dispose();
  }
}
