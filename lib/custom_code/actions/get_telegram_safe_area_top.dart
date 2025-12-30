// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:js' as js;

double getTelegramSafeAreaTop() {
  final safeArea = js.context['Telegram']?['WebApp']?['contentSafeArea'];
  if (safeArea == null) return 0.0;
  return (safeArea['top'] ?? 0).toDouble();
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
