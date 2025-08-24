import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapView extends StatelessWidget {
  final LatLng position;
  final String locationName;
  final double height;

  const GoogleMapView({
    super.key,
    required this.position,
    required this.locationName,
    this.height = 300,
  });

  @override
  Widget build(BuildContext context) {
    try {
      return SizedBox(
        height: height,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: GoogleMap(
            initialCameraPosition: CameraPosition(target: position, zoom: 15),
            markers: {
              Marker(
                markerId: const MarkerId('location'),
                position: position,
                infoWindow: InfoWindow(title: locationName),
              ),
            },
            myLocationEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),
        ),
      );
    } catch (e) {
      return SizedBox(
        height: height,
        width: double.infinity,
        child: Center(
          child: Text(
            'Error: Unable to display map for "$locationName"',
            style: const TextStyle(color: Colors.red, fontSize: 16),
          ),
        ),
      );
    }
  }
}
