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
import 'package:latlong2/latlong.dart' as ll;

import 'package:flutter/foundation.dart' show kIsWeb;

Future<LatLng> getLatLngFromCityName(String cityName) async {
  try {
    if (kIsWeb) {
      print('Geocoding не поддерживается в Web, возвращаю дефолт (Москва)');
      return LatLng(55.7558, 37.6173);
    }

    if (cityName.trim().isEmpty) {
      return LatLng(55.7558, 37.6173);
    }

    List<Location> locations = await locationFromAddress(cityName);

    if (locations.isEmpty) {
      return LatLng(55.7558, 37.6173);
    }

    final loc = locations.first;
    return LatLng(loc.latitude, loc.longitude);
  } catch (e) {
    print('Ошибка при геокодинге города: $e');
    return LatLng(55.7558, 37.6173);
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
