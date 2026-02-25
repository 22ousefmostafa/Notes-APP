import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationData {
  const LocationData({
    required this.latitude,
    required this.longitude,
    this.address,
    this.governorate,
  });

  final double latitude;
  final double longitude;
  final String? address;
  final String? governorate;
}

class LocationService {
  Future<LocationData?> tryGetLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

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
      ),
    );

    String? address;
    String? governorate;

    try {
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;

        final addressParts = <String>[];
        _addIfNotEmpty(addressParts, placemark.street);
        _addIfNotEmpty(addressParts, placemark.subLocality);
        _addIfNotEmpty(addressParts, placemark.locality);

        address = addressParts.isEmpty ? null : addressParts.join(', ');
        governorate = _clean(placemark.administrativeArea);
      }
    } catch (_) {
      // Keep save flow working even if reverse geocoding fails.
    }

    return LocationData(
      latitude: position.latitude,
      longitude: position.longitude,
      address: address,
      governorate: governorate,
    );
  }

  static void _addIfNotEmpty(List<String> target, String? value) {
    final cleanValue = _clean(value);
    if (cleanValue == null) return;

    final exists = target.any(
      (item) => item.toLowerCase() == cleanValue.toLowerCase(),
    );
    if (!exists) {
      target.add(cleanValue);
    }
  }

  static String? _clean(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }
    return trimmed;
  }
}
