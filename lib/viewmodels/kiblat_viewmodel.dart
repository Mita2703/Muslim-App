import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter_compass/flutter_compass.dart';

class KiblatViewModel extends ChangeNotifier {
  double _qiblaDirection = 295.4; // Default for Bekasi, Indonesia
  double _compassHeading = 0;
  String _location = 'Bekasi, Jawa Barat';
  double _latitude = -6.2382;
  double _longitude = 107.0012;
  double _distanceToKaaba = 7843;
  bool _isLoading = false;
  StreamSubscription<CompassEvent>? _compassSubscription;
  bool _hasCompass = false;

  double get qiblaDirection => _qiblaDirection;
  double get compassHeading => _compassHeading;
  String get location => _location;
  double get latitude => _latitude;
  double get longitude => _longitude;
  double get distanceToKaaba => _distanceToKaaba;
  bool get isLoading => _isLoading;
  bool get hasCompass => _hasCompass;

  String get formattedCoordinates => '${_latitude.toStringAsFixed(4)}° LS, ${_longitude.toStringAsFixed(4)}° BT';
  String get directionDescription => 'Barat Laut dari lokasi Anda';

  KiblatViewModel() {
    _calculateQiblaDirection();
    _initCompass();
  }

  void _initCompass() {
    try {
      _compassSubscription = FlutterCompass.events?.listen((event) {
        final heading = event.heading;
        if (heading != null) {
          _compassHeading = heading;
          _hasCompass = true;
          notifyListeners();
        }
      }, onError: (e) {
        _hasCompass = false;
        notifyListeners();
      });
    } catch (e) {
      _hasCompass = false;
    }
  }

  @override
  void dispose() {
    _compassSubscription?.cancel();
    super.dispose();
  }

  void _calculateQiblaDirection() {
    // Kaaba coordinates
    const kaabaLat = 21.4225;
    const kaabaLng = 39.8262;

    final lat1 = _latitude * pi / 180;
    final lat2 = kaabaLat * pi / 180;
    final dLng = (kaabaLng - _longitude) * pi / 180;

    final y = sin(dLng);
    final x = cos(lat1) * tan(lat2) - sin(lat1) * cos(dLng);
    
    var bearing = atan2(y, x) * 180 / pi;
    bearing = (bearing + 360) % 360;
    
    _qiblaDirection = bearing;

    // Calculate distance using Haversine formula
    final dLat = (kaabaLat - _latitude) * pi / 180;
    final dLon = (kaabaLng - _longitude) * pi / 180;
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    _distanceToKaaba = 6371 * c;
    
    notifyListeners();
  }

  void updateCompassHeading(double heading) {
    _compassHeading = heading;
    notifyListeners();
  }

  void setLocation(double lat, double lng, String locationName) {
    _latitude = lat;
    _longitude = lng;
    _location = locationName;
    _calculateQiblaDirection();
  }
}
