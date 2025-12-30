// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

String generateSchedule(
  bool? isMonday,
  DateTime? mondayStart,
  DateTime? mondayEnd,
  bool? isTuesday,
  DateTime? tuesdayStart,
  DateTime? tuesdayEnd,
  bool? isWednesday,
  DateTime? wednesdayStart,
  DateTime? wednesdayEnd,
  bool? isThursday,
  DateTime? thursdayStart,
  DateTime? thursdayEnd,
  bool? isFriday,
  DateTime? fridayStart,
  DateTime? fridayEnd,
  bool? isSaturday,
  DateTime? saturdayStart,
  DateTime? saturdayEnd,
  bool? isSunday,
  DateTime? sundayStart,
  DateTime? sundayEnd,
) {
  String formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return "$h:$m";
  }

  final days = [
    ['Пн', isMonday, mondayStart, mondayEnd],
    ['Вт', isTuesday, tuesdayStart, tuesdayEnd],
    ['Ср', isWednesday, wednesdayStart, wednesdayEnd],
    ['Чт', isThursday, thursdayStart, thursdayEnd],
    ['Пт', isFriday, fridayStart, fridayEnd],
    ['Сб', isSaturday, saturdayStart, saturdayEnd],
    ['Вс', isSunday, sundayStart, sundayEnd],
  ];

  // отфильтруем только валидные дни
  final filteredDays = days
      .where((d) {
        final isEnabled = d[1] == true;
        final start = d[2] as DateTime?;
        final end = d[3] as DateTime?;
        return isEnabled && start != null && end != null;
      })
      .map((d) =>
          [d[0], formatTime(d[2] as DateTime), formatTime(d[3] as DateTime)])
      .toList();

  if (filteredDays.isEmpty) return "";

  final ranges = <String>[];
  int? groupStart;
  String? currentRange;

  for (int i = 0; i < filteredDays.length; i++) {
    final day = filteredDays[i][0];
    final range = '${filteredDays[i][1]}-${filteredDays[i][2]}';

    if (currentRange == null) {
      groupStart = i;
      currentRange = range;
    } else if (currentRange == range) {
      // продолжаем группу
    } else {
      // закрываем предыдущую группу
      if (groupStart == i - 1) {
        ranges.add('${filteredDays[groupStart!][0]} $currentRange');
      } else {
        ranges.add(
            '${filteredDays[groupStart!][0]}-${filteredDays[i - 1][0]} $currentRange');
      }
      groupStart = i;
      currentRange = range;
    }

    if (i == filteredDays.length - 1) {
      if (groupStart == i) {
        ranges.add('${filteredDays[groupStart!][0]} $currentRange');
      } else {
        ranges.add(
            '${filteredDays[groupStart!][0]}-${filteredDays[i][0]} $currentRange');
      }
    }
  }

  return ranges.join(', ');
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
