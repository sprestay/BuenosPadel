// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart' as ll;

Future<String?> getFormattedDistanceFromUserToAddress(
  LatLng? userLocation,
  String? address,
) async {
  try {
    if (userLocation == null || address == null || address.trim().isEmpty) {
      return null;
    }

    final locations = await locationFromAddress(address);
    if (locations.isEmpty) return null;

    final enterpriseLocation = locations.first;

    final distanceInMeters = Geolocator.distanceBetween(
      userLocation.latitude,
      userLocation.longitude,
      enterpriseLocation.latitude,
      enterpriseLocation.longitude,
    );

    if (distanceInMeters < 1000) {
      return '${distanceInMeters.toStringAsFixed(0)} м';
    } else {
      final distanceInKm = distanceInMeters / 1000;
      return '${distanceInKm.toStringAsFixed(2)} км';
    }
  } catch (e) {
    print('Ошибка при вычислении расстояния: $e');
    return null;
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
