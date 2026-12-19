import 'dart:async';

import 'package:geolocator/geolocator.dart';

class DeviceLocation {
  const DeviceLocation({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;
}

enum LocationIssue {
  serviceDisabled,
  permissionDenied,

  /// Only the system settings can grant access again.
  permissionDeniedForever,
  unavailable,
}

class LocationException implements Exception {
  const LocationException(this.issue);

  final LocationIssue issue;

  @override
  String toString() => 'LocationException($issue)';
}

abstract class LocationService {
  /// Asks for permission when needed. Throws [LocationException].
  Future<DeviceLocation> getCurrentLocation();

  Future<void> openSettings(LocationIssue issue);
}

class GeolocatorLocationService implements LocationService {
  const GeolocatorLocationService();

  static const Duration _timeLimit = Duration(seconds: 20);

  @override
  Future<DeviceLocation> getCurrentLocation() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationException(LocationIssue.serviceDisabled);
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    switch (permission) {
      case LocationPermission.denied:
        throw const LocationException(LocationIssue.permissionDenied);
      case LocationPermission.deniedForever:
        throw const LocationException(LocationIssue.permissionDeniedForever);
      case LocationPermission.whileInUse:
      case LocationPermission.always:
      case LocationPermission.unableToDetermine:
        break;
    }
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: _timeLimit,
        ),
      );
      return DeviceLocation(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } on LocationServiceDisabledException {
      throw const LocationException(LocationIssue.serviceDisabled);
    } on PermissionDeniedException {
      throw const LocationException(LocationIssue.permissionDenied);
    } on TimeoutException {
      throw const LocationException(LocationIssue.unavailable);
    }
  }

  @override
  Future<void> openSettings(LocationIssue issue) async {
    if (issue == LocationIssue.serviceDisabled) {
      await Geolocator.openLocationSettings();
    } else {
      await Geolocator.openAppSettings();
    }
  }
}
