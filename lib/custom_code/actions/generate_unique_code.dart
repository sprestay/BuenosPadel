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

Future<String> generateUniqueCode(List<PurchasesRow>? purchases) async {
  final Set<String> existingCodes = {};

  if (purchases != null) {
    for (final p in purchases) {
      if (p.code != null) existingCodes.add(p.code!);
    }
  }

  final random = Random();
  const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  int numberLength = 4;
  int attempts = 0;

  while (true) {
    final letter = letters[random.nextInt(letters.length)];
    final number =
        List.generate(numberLength, (_) => random.nextInt(10)).join();
    final newCode = '#$letter$number';

    if (!existingCodes.contains(newCode)) {
      return newCode;
    }

    attempts++;
    if (attempts > 1000) {
      numberLength++;
      attempts = 0;
    }
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
