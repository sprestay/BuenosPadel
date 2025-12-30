// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart' as geo;
import '/flutter_flow/lat_lng.dart';

Future<LatLng?> getLatLngFromAddress(String address, String city) async {
  String normalizeAddress(String input) {
    String result = input.toLowerCase();

    result = result
        .replaceAll(RegExp(r'\bд\.?\s*'), '')
        .replaceAll(RegExp(r'[,.]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    result = result
        .replaceAll(RegExp(r'\bул\.?\b'), 'улица')
        .replaceAll(RegExp(r'\bпр-?т\.?\b'), 'проспект')
        .replaceAll(RegExp(r'\bпросп\.?\b'), 'проспект')
        .replaceAll(RegExp(r'\bпер\.?\b'), 'переулок')
        .replaceAll(RegExp(r'\bш\.?\b'), 'шоссе')
        .replaceAll(RegExp(r'\bпл\.?\b'), 'площадь')
        .replaceAll(RegExp(r'\bнаб\.?\b'), 'набережная')
        .replaceAll(RegExp(r'\bб-р\.?\b'), 'бульвар')
        .replaceAll(RegExp(r'\bтуп\.?\b'), 'тупик');

    result = result.replaceAllMapped(
        RegExp(r'(\d+)\s*корп(ус)?\.?\s*(\d+)', caseSensitive: false),
        (m) => '${m[1]}к${m[3]}');
    result = result.replaceAllMapped(
        RegExp(r'(\d+)\s*стр(оение)?\.?\s*(\d+)', caseSensitive: false),
        (m) => '${m[1]}с${m[3]}');

    return result;
  }

  final normalized = normalizeAddress(address);
  final fullQuery = '$normalized, $city, Россия';
  final cityLower = city.toLowerCase();

  if (kIsWeb) {
    final encoded = Uri.encodeComponent(fullQuery);
    final url =
        'https://nominatim.openstreetmap.org/search?q=$encoded&format=json&limit=1';

    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'User-Agent': 'FlutterFlowGeocoder/1.0 (your_email@example.com)',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data != null && data is List && data.isNotEmpty) {
          final displayName = data[0]['display_name']?.toString().toLowerCase();
          if (displayName != null && !displayName.contains(cityLower)) {
            print('⚠️ Nominatim matched wrong city: $displayName');
            return null;
          }

          final lat = double.tryParse(data[0]['lat']);
          final lon = double.tryParse(data[0]['lon']);
          if (lat != null && lon != null) {
            return LatLng(lat, lon);
          }
        }
      } else {
        print('❌ Nominatim error: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Nominatim exception: $e');
    }
  } else {
    try {
      final locations = await geo.locationFromAddress(fullQuery);
      if (locations.isNotEmpty) {
        final loc = locations.first;
        return LatLng(loc.latitude, loc.longitude);
      }
    } catch (e) {
      print('❌ Geocoding error (mobile): $e');
    }
  }

  return null;
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
