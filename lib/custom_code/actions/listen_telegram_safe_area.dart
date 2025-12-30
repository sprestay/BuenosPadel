// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:html' as html;
import 'dart:js_util' as js_util;

Future<void> listenTelegramSafeArea() async {
  html.window.addEventListener('telegramSafeAreaChanged', (event) {
    final customEvent = event as html.CustomEvent;
    final area = customEvent.detail;

    final top = js_util.getProperty(area, 'top') ?? 0;
    final bottom = js_util.getProperty(area, 'bottom') ?? 0;

    FFAppState().telegramSafeAreaTop = (top as num).toDouble();
    FFAppState().telegramSafeAreaBottom = (bottom as num).toDouble();
  });

  // сразу читаем текущее значение
  final webApp = js_util.getProperty(
      js_util.getProperty(html.window, 'Telegram'), 'WebApp');
  if (webApp != null) {
    final area = js_util.getProperty(webApp, 'contentSafeArea');
    if (area != null) {
      final top = js_util.getProperty(area, 'top') ?? 0;
      final bottom = js_util.getProperty(area, 'bottom') ?? 0;

      FFAppState().telegramSafeAreaTop = (top as num).toDouble();
      FFAppState().telegramSafeAreaBottom = (bottom as num).toDouble();
    }
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
