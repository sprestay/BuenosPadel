// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:geolocator/geolocator.dart';
import 'package:app_settings/app_settings.dart';

Future<bool> ensureLocationServiceEnabled(BuildContext context) async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

  if (serviceEnabled) return true;

  // Показываем диалог, чтобы попросить включить геолокацию
  bool? userWantsToEnable = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Геолокация отключена'),
      content:
          Text('Для продолжения включите службы геолокации на устройстве.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text('Отмена'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context, true);
          },
          child: Text('Включить'),
        ),
      ],
    ),
  );

  if (userWantsToEnable != true) return false;

  // Открываем настройки геолокации
  await AppSettings.openAppSettings(type: AppSettingsType.location);

  // Немного подождём, чтобы пользователь успел включить (опционально можно добавить таймер ожидания)
  await Future.delayed(Duration(seconds: 3));

  // Проверяем снова
  return await Geolocator.isLocationServiceEnabled();
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
