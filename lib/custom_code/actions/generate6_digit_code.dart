// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:math';

String generate6DigitCode() {
  final random = Random();
  final code = random.nextInt(900000) + 100000; // диапазон: 100000–999999
  return code.toString();
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
