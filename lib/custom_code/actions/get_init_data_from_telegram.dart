// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:js_util' as js;

Future<String?> getInitDataFromTelegram() async {
  try {
    final telegram = js.getProperty(js.globalThis, 'Telegram');
    if (telegram == null) return null;

    final webApp = js.getProperty(telegram, 'WebApp');
    final initData = js.getProperty(webApp, 'initData') ??
        js.getProperty(webApp, 'initDataUnsafe');
    return initData?.toString();
  } catch (e) {
    print('Ошибка при получении initData: $e');
    return null;
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
