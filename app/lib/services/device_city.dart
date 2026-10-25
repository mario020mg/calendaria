import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

/// The city the phone is in, for event search: asks for location permission
/// (city-level accuracy is enough), takes one position and turns it into a
/// place name with the phone's own geocoder. Null when location is off,
/// permission is refused, or no city could be found.
Future<String?> deviceCity() async {
  try {
    if (!await Geolocator.isLocationServiceEnabled()) return null;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return null;
    }
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 20),
      ),
    );
    final places =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    for (final p in places) {
      for (final name in [
        p.locality,
        p.subAdministrativeArea,
        p.administrativeArea
      ]) {
        if (name != null && name.trim().isNotEmpty) return name.trim();
      }
    }
    return null;
  } catch (e) {
    debugPrint('deviceCity failed: $e');
    return null;
  }
}
