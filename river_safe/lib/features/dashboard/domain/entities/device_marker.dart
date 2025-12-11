import 'package:latlong2/latlong.dart';

class DeviceMarker {
  final String id;
  final String name;
  final String locationName;
  final LatLng position;
  final bool isAlert;

  DeviceMarker({
    required this.id,
    required this.name,
    required this.locationName,
    required this.position,
    this.isAlert = false,
  });
}