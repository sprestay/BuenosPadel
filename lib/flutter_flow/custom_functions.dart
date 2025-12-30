import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

String? formatPhoneNumber(String input) {
  // Удаляем все нецифровые символы
  String digits = input.replaceAll(RegExp(r'\D'), '');

  // Проверка: 11 цифр и первая 8 или 7
  if (digits.length == 11) {
    if (digits.startsWith('8')) {
      digits = '7' + digits.substring(1);
    } else if (!digits.startsWith('7')) {
      return null;
    }
    return '+$digits';
  }

  // Если не 11 цифр — возвращаем null
  return null;
}

bool checkIfCity(String type) {
  // Проверяем, равно ли значение переменной type строке 'header'
  return type == 'city';
}

bool checkIfHeader(String type) {
  // Проверяем, равно ли значение переменной type строке 'header'
  return type == 'header';
}

bool isLabelMatch(
  String label,
  String searchQuery,
) {
  return label.toLowerCase().contains(searchQuery.toLowerCase());
}

String removeTrailingSpaces(String? input) {
  return input?.trimRight() ?? '';
}

List<String> getTime() {
  return [
    'Все',
    'Сегодня',
    'Завтра',
    'На этой неделе',
  ];
}

List<String> getDistance() {
  return [
    'Все',
    'До 500 м',
    'До 1 км',
    'До 3 км',
    'До 5 км',
  ];
}

int? calculateDistanceInMeters(
  LatLng? userLocation,
  LatLng? shopLocation,
) {
  double _degToRad(double deg) => deg * math.pi / 180;

  if (userLocation == null || shopLocation == null) {
    return null;
  }

  const earthRadiusKm = 6371.0;

  double dLat = _degToRad(shopLocation.latitude - userLocation.latitude);
  double dLon = _degToRad(shopLocation.longitude - userLocation.longitude);

  double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(_degToRad(userLocation.latitude)) *
          math.cos(_degToRad(shopLocation.latitude)) *
          math.sin(dLon / 2) *
          math.sin(dLon / 2);

  double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  double distanceKm = earthRadiusKm * c;

  int distanceMeters = (distanceKm * 1000).round();
  return distanceMeters;
}

double? calculateAverage(List<int>? numbers) {
  if (numbers == null || numbers.isEmpty) return 0;

  int sum = numbers.fold(0, (a, b) => a + b);
  double avg = sum / numbers.length;

  // Округляем до 1 знака после запятой
  double rounded = (avg * 10).roundToDouble() / 10;

  // Если это целое число, возвращаем без десятичной части
  if (rounded == rounded.toInt()) {
    return rounded.toInt().toDouble(); // всё равно double, но выглядит как 3
  }

  return rounded;
}

List<String> getCategories() {
  return [
    'Все',
    'Выпечка',
    'Продукты',
    'Напитки',
    'Фрукты',
    'Овощи',
    'Кофе',
    'Молочные продукты',
    'Десерты',
    'Готовая еда (салаты, супы, вторые блюда)',
  ];
}

List<String> extractCities(List<String> addresses) {
  if (addresses.isEmpty) return [];

  final cityRegExp = RegExp(
    r'(?:^|,)\s*(?:г\.?|город)?\s*([А-ЯЁ][а-яё\- ]+)',
    caseSensitive: false,
  );

  final cities = <String>{};

  for (final address in addresses) {
    if (address.trim().isEmpty) continue;

    final match = cityRegExp.firstMatch(address);
    if (match != null) {
      final city = match.group(1)?.trim();
      if (city != null && city.isNotEmpty) {
        cities.add(city);
      }
    }
  }

  return cities.toList();
}

List<dynamic> getAvailableCourtSlots1hour(
  List<CourtRow> courts,
  List<GamesRow> games,
  List<CourtReservesRow> reserves,
  DateTime dateTime,
) {
  final now = DateTime.now();

  // Определяем: выбран ли сегодняшний день
  final bool isToday = dateTime.year == now.year &&
      dateTime.month == now.month &&
      dateTime.day == now.day;

  // День, для которого строим расписание
  final baseDate = isToday ? now : dateTime;

  DateTime postgresTimeToDateTime(DateTime date, PostgresTime time) {
    final t = time.toString().split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(t[0]),
      int.parse(t[1]),
    );
  }

  DateTime ceilToNextHalfHour(DateTime dt) {
    int add = (dt.minute % 30 == 0) ? 0 : (30 - dt.minute % 30);
    final r = dt.add(Duration(minutes: add));
    return DateTime(r.year, r.month, r.day, r.hour, r.minute);
  }

  List<String> expandDays(String raw) {
    final days = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

    raw = raw
        .replaceAll('–', '-')
        .replaceAll('—', '-')
        .replaceAll('−', '-')
        .replaceAll(' ', '');

    if (raw.contains('-')) {
      final p = raw.split('-');
      if (p.length != 2) return [];
      if (!days.contains(p[0]) || !days.contains(p[1])) return [];

      int ai = days.indexOf(p[0]);
      int bi = days.indexOf(p[1]);

      return (ai <= bi)
          ? days.sublist(ai, bi + 1)
          : (days.sublist(ai) + days.sublist(0, bi + 1));
    }

    if (raw.contains(',')) {
      return raw.split(',').where((d) => days.contains(d)).toList();
    }

    return days.contains(raw) ? [raw] : [];
  }

  final dayNames = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
  final dayStr = dayNames[baseDate.weekday - 1];

  List<Map<String, dynamic>> allSlots = [];

  for (var court in courts) {
    final schedule = court.schedule ?? '';

    // Исправленный RegExp – корректно парсит расписание
    final regex =
        RegExp(r'([ПнВтСрЧтПтСбВс,–—−\- ]+)\s+(\d{2}:\d{2})-(\d{2}:\d{2})');

    for (final match in regex.allMatches(schedule)) {
      final daysRaw = match.group(1)!;
      final fromStr = match.group(2)!;
      final toStr = match.group(3)!;

      final activeDays = expandDays(daysRaw);
      if (!activeDays.contains(dayStr)) continue;

      final f = fromStr.split(':');
      final t = toStr.split(':');

      final startTime = DateTime(
        baseDate.year,
        baseDate.month,
        baseDate.day,
        int.parse(f[0]),
        int.parse(f[1]),
      );

      final endTime = DateTime(
        baseDate.year,
        baseDate.month,
        baseDate.day,
        int.parse(t[0]),
        int.parse(t[1]),
      );

      DateTime slotTime;

      if (isToday) {
        // Сегодня → не показывать прошедшее
        slotTime = startTime.isAfter(now)
            ? ceilToNextHalfHour(startTime)
            : ceilToNextHalfHour(now);
      } else {
        // Другой день → начинаем строго от начала расписания
        slotTime = ceilToNextHalfHour(startTime);
      }

      while (slotTime
          .add(const Duration(minutes: 60))
          .isBefore(endTime.add(const Duration(minutes: 1)))) {
        final slotEnd = slotTime.add(const Duration(minutes: 60));

        // ---- Проверка конфликтов ----

        bool gameConflict = games.any((g) {
          if (g.isEnded == true || g.isCanceled == true) return false;
          if (g.court != court.id) return false;
          if (g.date == null || g.time == null) return false;

          final gs = postgresTimeToDateTime(g.date!, g.time!);
          final ge = gs.add(const Duration(minutes: 90));

          return !(ge.isBefore(slotTime) || gs.isAfter(slotEnd));
        });

        if (gameConflict) {
          slotTime = slotTime.add(const Duration(minutes: 30));
          continue;
        }

        bool reserveConflict = reserves.any((r) {
          if (r.isEnded == true || r.isCanceled == true) return false;
          if (r.court != court.id) return false;
          if (r.date == null || r.timeStart == null || r.timeEnd == null)
            return false;

          final rs = postgresTimeToDateTime(r.date!, r.timeStart!);
          final re = postgresTimeToDateTime(r.date!, r.timeEnd!);

          return !(re.isBefore(slotTime) || rs.isAfter(slotEnd));
        });

        if (!reserveConflict) {
          // ----- Вычисляем максимальную доступную длину (60, 90, 120...) -----

          int availableMinutes = 60;
          DateTime stretchStart = slotEnd;

          while (stretchStart
              .add(const Duration(minutes: 30))
              .isBefore(endTime.add(const Duration(minutes: 1)))) {
            final nextEnd = stretchStart.add(const Duration(minutes: 30));

            bool conflict = games.any((g) {
              if (g.isEnded == true || g.isCanceled == true) return false;
              if (g.court != court.id) return false;
              if (g.date == null || g.time == null) return false;

              final gs = postgresTimeToDateTime(g.date!, g.time!);
              final ge = gs.add(const Duration(minutes: 90));

              return !(ge.isBefore(stretchStart) || gs.isAfter(nextEnd));
            });

            if (!conflict) {
              conflict = reserves.any((r) {
                if (r.isEnded == true || r.isCanceled == true) return false;
                if (r.court != court.id) return false;
                if (r.date == null || r.timeStart == null || r.timeEnd == null)
                  return false;

                final rs = postgresTimeToDateTime(r.date!, r.timeStart!);
                final re = postgresTimeToDateTime(r.date!, r.timeEnd!);

                return !(re.isBefore(stretchStart) || rs.isAfter(nextEnd));
              });
            }

            if (conflict) break;

            availableMinutes += 30;
            stretchStart = nextEnd;
          }

          allSlots.add({
            'time':
                '${slotTime.hour.toString().padLeft(2, '0')}:${slotTime.minute.toString().padLeft(2, '0')}',
            'courtId': court.id,
            'courtNumber': court.number ?? 9999,
            'dateTime': slotTime,
            'duration': availableMinutes,
          });
        }

        slotTime = slotTime.add(const Duration(minutes: 30));
      }
    }
  }

  // ---- Сортировка ----

  allSlots.sort((a, b) {
    final t = (a['dateTime'] as DateTime).compareTo(b['dateTime'] as DateTime);
    return t != 0
        ? t
        : (a['courtNumber'] as int).compareTo(b['courtNumber'] as int);
  });

  // ---- Группировка ----

  for (int i = 0; i < allSlots.length; i++) {
    allSlots[i]['group'] = i ~/ 6;
    allSlots[i].remove('dateTime');
    allSlots[i].remove('courtNumber');
  }

  return allSlots;
}

int countCharacters(String input) {
  return input.length;
}

List<String> getStamp() {
  return ['Все', 'Сегодня', 'Неделя', 'Месяц'];
}

int parseDistanceToMeters(String input) {
  input = input.trim().toLowerCase();

  // Убираем "до", если есть
  if (input.startsWith('до')) {
    input = input.replaceFirst('до', '').trim();
  }

  if (input.endsWith('м')) {
    // Пример: "500 м"
    return int.tryParse(input.replaceAll('м', '').trim()) ?? 0;
  } else if (input.contains('км')) {
    // Пример: "1 км", "1,7 км"
    String value = input.replaceAll('км', '').trim().replaceAll(',', '.');
    double km = double.tryParse(value) ?? 0;
    return (km * 1000).round();
  }

  return 0; // если вообще не смогли распарсить
}

String extractCityFromAddress(String address) {
  final parts = address.split(',').map((e) => e.trim()).toList();

  for (var part in parts) {
    // Отфильтровываем явно не город
    final lower = part.toLowerCase();
    if (lower.contains('ул.') ||
        lower.contains('улица') ||
        lower.contains('пр.') ||
        lower.contains('проспект') ||
        lower.contains('д.') ||
        RegExp(r'\d{5,6}').hasMatch(part)) {
      continue;
    }

    // Проверяем: начинается с заглавной, все символы кириллица
    final isLikelyCity = RegExp(r'^[А-ЯЁ][а-яё\s\-]+$').hasMatch(part);
    if (isLikelyCity) {
      return part;
    }
  }

  return '';
}

String? formatDistanceFromLatLng(
  LatLng? userLocation,
  LatLng? shopLocation,
) {
  double _degToRad(double deg) => deg * math.pi / 180;

  if (userLocation == null || shopLocation == null) {
    return null;
  }

  const earthRadiusKm = 6371.0;

  double dLat = _degToRad(shopLocation.latitude - userLocation.latitude);
  double dLon = _degToRad(shopLocation.longitude - userLocation.longitude);

  double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(_degToRad(userLocation.latitude)) *
          math.cos(_degToRad(shopLocation.latitude)) *
          math.sin(dLon / 2) *
          math.sin(dLon / 2);

  double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  double distanceKm = earthRadiusKm * c;

  if (distanceKm < 1.0) {
    int distanceMeters = (distanceKm * 1000).round();
    return '$distanceMeters м';
  } else {
    double roundedKm = (distanceKm * 10).roundToDouble() / 10.0;
    return '$roundedKm км';
  }
}

bool isLessThanOrEqual(
  int? a,
  int? b,
) {
  if (a == null || b == null) return false;
  return a <= b;
}

String formatDateTime(DateTime dateTime) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

  final difference = today.difference(date).inDays;

  if (difference == 0) {
    // Сегодня
    return "${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}";
  } else if (difference == 1) {
    // Вчера
    return "Вчера";
  } else if (difference < 7) {
    // В пределах недели
    const weekdays = [
      'Понедельник',
      'Вторник',
      'Среда',
      'Четверг',
      'Пятница',
      'Суббота',
      'Воскресенье'
    ];
    return weekdays[date.weekday - 1];
  } else {
    // Давно
    return "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}";
  }
}

DateTimeRange getLast30DaysRange() {
  final now = DateTime.now();
  final end = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
  final start = end.subtract(const Duration(days: 29)).copyWith(
        hour: 0,
        minute: 0,
        second: 0,
        millisecond: 0,
      );
  return DateTimeRange(start: start, end: end);
}

String formatSmartNumber(double value) {
  if (value % 1 == 0) {
    return value.toInt().toString();
  } else {
    return value.toString();
  }
}

String formatDouble(double? value) {
  if (value == null || value.isNaN) return '0';

  double rounded = (value * 10).roundToDouble() / 10;

  if (rounded % 1 == 0) {
    return rounded.toInt().toString();
  } else {
    return rounded.toStringAsFixed(1);
  }
}

double safeDivideRatings(
  int? rates,
  int? commentsCount,
) {
  final int safeRates = rates ?? 0;
  final int safeComments = commentsCount ?? 0;

  if (safeComments == 0) return 0.0;

  final double result = safeRates / safeComments;

  // Если вдруг результат NaN или бесконечность — возвращаем 0
  if (result.isNaN || result.isInfinite) return 0.0;

  return result;
}

DateTimeRange subtractDaysFromToday(int daysToSubtract) {
  final now = DateTime.now();
  // отнимаем (daysToSubtract - 1), чтобы включить сегодняшний день
  final targetDate = now.subtract(Duration(days: daysToSubtract - 1));
  final start =
      DateTime(targetDate.year, targetDate.month, targetDate.day); // 00:00
  final end = DateTime(targetDate.year, targetDate.month, targetDate.day, 23,
      59, 59, 999); // 23:59:59.999
  return DateTimeRange(start: start, end: end);
}

DateTime stripTime(DateTime date) {
  return DateTime(date.year, date.month, date.day);
}

String getShortWeekdayFromTodayMinus(int daysToSubtract) {
  final now = DateTime.now();
  // Сдвигаем на (daysToSubtract - 1), чтобы включить сегодняшний день
  final result = now.subtract(Duration(days: daysToSubtract - 1));
  final date = DateTime(result.year, result.month, result.day);

  const weekdays = ['пн', 'вт', 'ср', 'чт', 'пт', 'сб', 'вс'];
  return weekdays[date.weekday - 1];
}

DateTimeRange getPrevious7DaysRange() {
  final now = DateTime.now();
  final end = DateTime(
      now.year, now.month, now.day, 23, 59, 59, 999); // сегодня до конца дня
  final start = end.subtract(const Duration(days: 6)).copyWith(
      hour: 0,
      minute: 0,
      second: 0,
      millisecond: 0); // 6 дней назад, начало дня
  return DateTimeRange(start: start, end: end);
}

double divideAndMultiply(
  double? a,
  double? b,
  double? multiplier,
) {
  if (a == null || b == null || multiplier == null || b == 0) {
    return 0;
  }
  return (a / b) * multiplier;
}

String pluralize(
  int number,
  String one,
  String few,
  String many,
) {
  int n = number.abs() % 100;
  int n1 = n % 10;

  if (n > 10 && n < 20) return many;
  if (n1 > 1 && n1 < 5) return few;
  if (n1 == 1) return one;
  return many;
}

DateTime parseSlotEnd(String slot) {
  final parts = slot.split(' - ')[1].split(':');
  final now = DateTime.now();
  return DateTime(
      now.year, now.month, now.day, int.parse(parts[0]), int.parse(parts[1]));
}

DateTimeRange getTodayRange() {
  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day, 0, 0, 0, 0);
  final end = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
  return DateTimeRange(start: start, end: end);
}

String formatName(String fullName) {
  final parts = fullName.trim().split(RegExp(r'\s+'));

  if (parts.length >= 2) {
    String first, last;

    bool isLikelyFirstName(String word) {
      final lower = word.toLowerCase();
      return lower.endsWith('а') ||
          lower.endsWith('я') ||
          lower.endsWith('й') ||
          lower.endsWith('н') ||
          lower.endsWith('м') ||
          lower.endsWith('л') ||
          lower.endsWith('слав') ||
          lower.endsWith('вей') ||
          lower.endsWith('им') ||
          lower.endsWith('ел') ||
          lower.endsWith('ей');
    }

    if (isLikelyFirstName(parts[0]) && !isLikelyFirstName(parts[1])) {
      first = parts[0];
      last = parts[1];
    } else if (isLikelyFirstName(parts[1]) && !isLikelyFirstName(parts[0])) {
      first = parts[1];
      last = parts[0];
    } else {
      return fullName; // Неуверенно — оставляем как есть
    }

    final initial = last.isNotEmpty ? '${last[0]}.' : '';
    return '$first $initial';
  }

  return fullName;
}

String formatPhoneHide(String phone) {
  final digits = phone.replaceAll(RegExp(r'\D'), '');

  // Проверка, что номер имеет нужную длину
  if (digits.length < 10) return phone;

  // Если начинается с 8, меняем на 7
  String clean = digits.length == 11 && digits.startsWith('8')
      ? '7${digits.substring(1)}'
      : digits.length == 11 && digits.startsWith('7')
          ? digits
          : digits.length == 10
              ? '7$digits'
              : digits;

  if (clean.length != 11) return phone;

  final code = clean.substring(1, 4); // 9**
  final maskedCode = '${code[0]}**';
  final part1 = '***';
  final part2 = clean.substring(7, 9); // 45
  final part3 = clean.substring(9, 11); // 67

  return '+7 ($maskedCode) $part1-$part2-$part3';
}

DateTimeRange subtractWeeksFromToday(int weeksToSubtract) {
  final now = DateTime.now();

  // Сколько дней нужно отступить от сегодня до начала нужной недели
  final daysToSubtract = weeksToSubtract * 7;

  // Начало диапазона: 00:00 того дня
  final start = DateTime(now.year, now.month, now.day)
      .subtract(Duration(days: daysToSubtract));

  // Конец диапазона: 23:59:59.999 через 6 дней после старта
  final end = start.add(const Duration(
      days: 6, hours: 23, minutes: 59, seconds: 59, milliseconds: 999));

  return DateTimeRange(start: start, end: end);
}

String? findNextAvailableSlot(
  String schedule,
  String? timeChoisedFilter,
) {
  final now = DateTime.now();
  final days = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

  final Map<int, String> weekSchedule = {};
  final parts = schedule.split(', ');
  for (var part in parts) {
    final match =
        RegExp(r'^([ПнВтСрЧтПтСбВс]{2})(?:-([ПнВтСрЧтПтСбВс]{2}))?\s+(.+)$')
            .firstMatch(part.trim());

    if (match != null) {
      final from = days.indexOf(match.group(1)!);
      final to = match.group(2) != null ? days.indexOf(match.group(2)!) : from;
      final timeRange = match.group(3)!;
      for (int i = from; i <= to; i++) {
        weekSchedule[i % 7] = timeRange;
      }
    }
  }

  for (int offset = 0; offset < 7; offset++) {
    final checkDate = now.add(Duration(days: offset));
    final dow = checkDate.weekday - 1;
    final scheduleForDay = weekSchedule[dow];
    if (scheduleForDay == null) continue;

    final match = RegExp(r'^(\d{2}):(\d{2})\s*-\s*(\d{2}):(\d{2})$')
        .firstMatch(scheduleForDay);
    if (match == null) continue;

    final openH = int.parse(match.group(1)!);
    final openM = int.parse(match.group(2)!);
    final closeH = int.parse(match.group(3)!);
    final closeM = int.parse(match.group(4)!);

    final from =
        '${openH.toString().padLeft(2, '0')}:${openM.toString().padLeft(2, '0')}';
    final to =
        '${closeH.toString().padLeft(2, '0')}:${closeM.toString().padLeft(2, '0')}';

    String label;
    if (offset == 0)
      label = 'сегодня';
    else if (offset == 1)
      label = 'завтра';
    else if (offset == 2)
      label = 'послезавтра';
    else {
      final d = checkDate.day.toString().padLeft(2, '0');
      final m = checkDate.month.toString().padLeft(2, '0');
      final y = checkDate.year.toString().substring(2);
      label = '$d.$m.$y';
    }

    // ⛳ Обработка только фильтра "Завтра"
    if (timeChoisedFilter == "Завтра" && offset != 1) {
      continue;
    }

    if (offset == 0) {
      final nowMinutes = now.hour * 60 + now.minute;
      int nextHour = now.hour + ((now.minute >= 30) ? 1 : 0);

      int slotStart = nextHour * 60;
      int slotEnd = slotStart + 120;

      final openMinutes = openH * 60 + openM;
      final closeMinutes = closeH * 60 + closeM;

      if (slotEnd > closeMinutes) {
        if (closeMinutes - 120 >= openMinutes) {
          slotStart = closeMinutes - 120;
          slotEnd = closeMinutes;
        } else {
          continue;
        }
      }

      final slotFrom = '${(slotStart ~/ 60).toString().padLeft(2, '0')}:00';
      final slotTo = '${(slotEnd ~/ 60).toString().padLeft(2, '0')}:00';
      return '$label $slotFrom-$slotTo';
    } else {
      return '$label $from-$to';
    }
  }

  return null;
}

String formatDateTimeSmart(
  DateTime start,
  DateTime end,
) {
  final now = DateTime.now();
  final input = DateTime(start.year, start.month, start.day);
  final today = DateTime(now.year, now.month, now.day);

  final diff = input.difference(today).inDays;

  String dayLabel;
  switch (diff) {
    case -2:
      dayLabel = 'Позавчера';
      break;
    case -1:
      dayLabel = 'Вчера';
      break;
    case 0:
      dayLabel = 'Сегодня';
      break;
    case 1:
      dayLabel = 'Завтра';
      break;
    case 2:
      dayLabel = 'Послезавтра';
      break;
    default:
      dayLabel =
          '${start.day.toString().padLeft(2, '0')}.${start.month.toString().padLeft(2, '0')}.${start.year}';
  }

  final startTime =
      '${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}';
  final endTime =
      '${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}';

  return '$dayLabel, $startTime - $endTime';
}

List<String> getTodayHalfHourSlotStrings(String schedule) {
  final now = DateTime.now();
  final weekdays = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
  final today = weekdays[now.weekday - 1];

  // 1) Нормализуем любые dash-символы и пробелы вокруг них → просто "-"
  schedule = schedule
      .replaceAll(RegExp(r'[–—]'), '-')
      .replaceAll(RegExp(r'\s*-\s*'), '-');

  // 2) Разбиваем по запятым и ищем сегмент для "сегодня"
  String? timeRange;
  for (var part in schedule.split(RegExp(r',\s*'))) {
    final m = RegExp(r'^([ПнВтСрЧтПтСбВс]{2})(?:-([ПнВтСрЧтПтСбВс]{2}))? (.+)$')
        .firstMatch(part.trim());
    if (m == null) continue;

    final startDay = m.group(1)!;
    final endDay = m.group(2) ?? startDay;
    final startIdx = weekdays.indexOf(startDay);
    final endIdx = weekdays.indexOf(endDay);
    final todayIdx = weekdays.indexOf(today);

    if (startIdx <= todayIdx && todayIdx <= endIdx) {
      timeRange = m.group(3)!; // например "10:00-23:59"
      break;
    }
  }
  if (timeRange == null) return []; // сегодня нет расписания

  // 3) Парсим время открытия / закрытия
  final t = RegExp(r'^(\d{1,2}):(\d{2})-(\d{1,2}):(\d{2})$')
      .firstMatch(timeRange.trim());
  if (t == null) return [];

  final open = DateTime(
    now.year,
    now.month,
    now.day,
    int.parse(t.group(1)!),
    int.parse(t.group(2)!),
  );
  final close = DateTime(
    now.year,
    now.month,
    now.day,
    int.parse(t.group(3)!),
    int.parse(t.group(4)!),
  );

  if (now.isAfter(close)) return []; // уже закрыто

  // 4) Генерим слоты по 30 минут, включаем только те, чей конец > now
  final List<String> result = [];
  DateTime slotStart = open;

  while (slotStart.isBefore(close)) {
    final potentialEnd = slotStart.add(const Duration(minutes: 30));
    final slotEnd = potentialEnd.isAfter(close) ? close : potentialEnd;

    if (slotEnd.isAfter(now)) {
      final from = '${slotStart.hour.toString().padLeft(2, '0')}:'
          '${slotStart.minute.toString().padLeft(2, '0')}';
      final to = '${slotEnd.hour.toString().padLeft(2, '0')}:'
          '${slotEnd.minute.toString().padLeft(2, '0')}';
      result.add('$from - $to');
    }

    slotStart = potentialEnd;
  }

  return result;
}

DateTime parseSlotStart(String slot) {
  final parts = slot.split(' - ')[0].split(':');
  final now = DateTime.now();
  return DateTime(
      now.year, now.month, now.day, int.parse(parts[0]), int.parse(parts[1]));
}

List<String> groupCitiesWithHeaders(List<String> cities) {
  final List<String> result = [];
  String? lastLetter;

  // Сортируем города
  cities.sort((a, b) => a.compareTo(b));

  for (final city in cities) {
    final firstLetter = city[0].toUpperCase();

    // Если новая буква — добавляем заголовок
    if (firstLetter != lastLetter) {
      result.add(firstLetter);
      lastLetter = firstLetter;
    }

    // Добавляем город
    result.add(city);
  }

  return result;
}

bool isHeader(String item) {
  return item.length == 1;
}

List<String> sortAlphabetically(List<String> items) {
  final List<String> sorted = List.from(items);
  sorted.sort((a, b) => a.compareTo(b));
  return sorted;
}

bool isMoreThanOneHourAgo(DateTime eventTime) {
  final now = DateTime.now();
  final difference = now.difference(eventTime);
  return difference.inMinutes > 60;
}

String getPackageWord(int count) {
  final mod100 = count % 100;
  final mod10 = count % 10;

  if (mod100 >= 11 && mod100 <= 14) {
    return 'пакетов';
  } else if (mod10 == 1) {
    return 'пакет';
  } else if (mod10 >= 2 && mod10 <= 4) {
    return 'пакета';
  } else {
    return 'пакетов';
  }
}

LatLng? tryParseLatLng(String? input) {
  if (input == null || input.trim().isEmpty) return null;

  // Удаляем все лишние символы
  input = input.replaceAll(RegExp(r'LatLng|\(|\)|lat:|lng:'), '').trim();

  final parts = input.split(',');
  if (parts.length != 2) return null;

  final lat = double.tryParse(parts[0].trim());
  final lng = double.tryParse(parts[1].trim());

  if (lat == null || lng == null) return null;

  return LatLng(lat, lng);
}

String pluralizeKort(int count) {
  final mod10 = count % 10;
  final mod100 = count % 100;

  if (mod100 >= 11 && mod100 <= 14) {
    return '$count кортов';
  }

  if (mod10 == 1) {
    return '$count корт';
  } else if (mod10 >= 2 && mod10 <= 4) {
    return '$count корта';
  } else {
    return '$count кортов';
  }
}

String formatDateTimeNew(DateTime? input) {
  if (input == null) return 'Неизвестно';

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final tomorrow = today.add(Duration(days: 1));
  final inputDate = DateTime(input.year, input.month, input.day);

  if (inputDate == today) {
    return 'Сегодня';
  } else if (inputDate == tomorrow) {
    return 'Завтра';
  } else {
    return '${input.day.toString().padLeft(2, '0')}.${input.month.toString().padLeft(2, '0')}.${input.year}';
  }
}

int hoursUntil(
  DateTime? date,
  DateTime? time,
) {
  if (date == null || time == null) return 0;

  final futureDateTime = DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
    time.second,
  );

  final now = DateTime.now();
  final duration = futureDateTime.difference(now);

  return duration.inHours;
}

String? pluralizeHours(double hours) {
  // Округлим вниз, чтобы решить по целому числу
  int intPart = hours.floor();
  int lastTwo = intPart % 100;
  int lastOne = intPart % 10;

  // Обработка дробных чисел — всегда "часа"
  if (hours % 1 != 0) return '$hours часа';

  // Склонение для целых чисел
  if (lastTwo >= 11 && lastTwo <= 14) {
    return '$hours часов';
  }
  if (lastOne == 1) {
    return '$hours час';
  }
  if (lastOne >= 2 && lastOne <= 4) {
    return '$hours часа';
  }
  return '$hours часов';
}

String formatTimeRange(DateTime? time) {
  if (time == null) return 'Неизвестно';

  final start = time;
  final end = time.add(Duration(minutes: 90));

  String format(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  return '${format(start)}-${format(end)}';
}

DateTime addMinutes(
  DateTime? dateTime,
  int minutes,
) {
  final safeDateTime = dateTime ?? DateTime.now();

  return safeDateTime.add(Duration(minutes: minutes));
}

List<int> getGames(List<GamePlayerRow> rows) {
  return rows.map((row) => row.game!).toList();
}

List<dynamic> getAvailableCourtSlots(
  List<CourtRow> courts,
  List<GamesRow> games,
  List<CourtReservesRow> reserves,
  DateTime dateTime,
) {
  final now = DateTime.now();

  // Проверяем, выбран ли текущий день
  final bool isToday = dateTime.year == now.year &&
      dateTime.month == now.month &&
      dateTime.day == now.day;

  // Рабочая дата (день, для которого строим расписание)
  final baseDate = isToday ? now : dateTime;

  DateTime postgresTimeToDateTime(DateTime date, PostgresTime time) {
    final t = time.toString().split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(t[0]),
      int.parse(t[1]),
    );
  }

  DateTime ceilToNextHalfHour(DateTime dt) {
    int add = (dt.minute % 30 == 0) ? 0 : (30 - dt.minute % 30);
    final d = dt.add(Duration(minutes: add));
    return DateTime(d.year, d.month, d.day, d.hour, d.minute);
  }

  List<String> expandDays(String daysRaw) {
    final days = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

    daysRaw = daysRaw
        .replaceAll('–', '-')
        .replaceAll('—', '-')
        .replaceAll('−', '-')
        .replaceAll(' ', '');

    if (daysRaw.contains('-')) {
      final parts = daysRaw.split('-');
      if (parts.length != 2) return [];
      final a = parts[0], b = parts[1];
      if (!days.contains(a) || !days.contains(b)) return [];

      int ai = days.indexOf(a);
      int bi = days.indexOf(b);

      if (ai <= bi) return days.sublist(ai, bi + 1);

      return days.sublist(ai) + days.sublist(0, bi + 1);
    }

    if (daysRaw.contains(',')) {
      return daysRaw.split(',').where((d) => days.contains(d)).toList();
    }

    return days.contains(daysRaw) ? [daysRaw] : [];
  }

  final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
  final dayStr = daysOfWeek[baseDate.weekday - 1];

  List<Map<String, dynamic>> allSlots = [];

  for (var court in courts) {
    final schedule = court.schedule ?? '';

    // Исправленный RegExp — корректно делит расписание на блоки
    final regex =
        RegExp(r'([ПнВтСрЧтПтСбВс,–—−\- ]+)\s+(\d{2}:\d{2})-(\d{2}:\d{2})');

    for (final match in regex.allMatches(schedule)) {
      final daysRaw = match.group(1)!;
      final from = match.group(2)!;
      final to = match.group(3)!;

      final activeDays = expandDays(daysRaw);
      if (!activeDays.contains(dayStr)) continue;

      final partsFrom = from.split(':');
      final partsTo = to.split(':');

      DateTime startTime = DateTime(
        baseDate.year,
        baseDate.month,
        baseDate.day,
        int.parse(partsFrom[0]),
        int.parse(partsFrom[1]),
      );

      DateTime endTime = DateTime(
        baseDate.year,
        baseDate.month,
        baseDate.day,
        int.parse(partsTo[0]),
        int.parse(partsTo[1]),
      );

      DateTime slotTime;

      if (isToday) {
        // Сегодня → учитывать текущее время
        slotTime = startTime.isAfter(now)
            ? ceilToNextHalfHour(startTime)
            : ceilToNextHalfHour(now);
      } else {
        // Другой день → начинать с начала расписания
        slotTime = ceilToNextHalfHour(startTime);
      }

      while (slotTime
          .add(const Duration(minutes: 90))
          .isBefore(endTime.add(const Duration(minutes: 1)))) {
        final slotEnd = slotTime.add(const Duration(minutes: 90));

        bool gameConflict = games.any((g) {
          if (g.isEnded == true || g.isCanceled == true) return false;
          if (g.court != court.id) return false;
          if (g.date == null || g.time == null) return false;

          final gs = postgresTimeToDateTime(g.date!, g.time!);
          final ge = gs.add(const Duration(minutes: 90));

          return !(ge.isBefore(slotTime) || gs.isAfter(slotEnd));
        });

        if (!gameConflict) {
          bool reserveConflict = reserves.any((r) {
            if (r.isEnded == true || r.isCanceled == true) return false;
            if (r.court != court.id) return false;
            if (r.date == null || r.timeStart == null || r.timeEnd == null)
              return false;

            final rs = postgresTimeToDateTime(r.date!, r.timeStart!);
            final re = postgresTimeToDateTime(r.date!, r.timeEnd!);

            return !(re.isBefore(slotTime) || rs.isAfter(slotEnd));
          });

          if (!reserveConflict) {
            allSlots.add({
              'time':
                  '${slotTime.hour.toString().padLeft(2, '0')}:${slotTime.minute.toString().padLeft(2, '0')}',
              'courtId': court.id,
              'courtNumber': court.number ?? 9999,
              'dateTime': slotTime,
            });
          }
        }

        slotTime = slotTime.add(const Duration(minutes: 30));
      }
    }
  }

  // сортировка
  allSlots.sort((a, b) {
    final t = (a['dateTime'] as DateTime).compareTo(b['dateTime'] as DateTime);
    return t != 0
        ? t
        : (a['courtNumber'] as int).compareTo(b['courtNumber'] as int);
  });

  // группировка
  for (int i = 0; i < allSlots.length; i++) {
    allSlots[i]['group'] = i ~/ 6;
    allSlots[i].remove('dateTime');
    allSlots[i].remove('courtNumber');
  }

  return allSlots;
}

List<dynamic> getUniqueGroups(List<dynamic> slots) {
  final groupSet = slots.map((slot) => slot['group'] as int).toSet();

  return groupSet.map((group) => {"group": group}).toList();
}

DateTime parseTimeToDateTime(
  String timeStr,
  DateTime? dateTime,
) {
  final base = dateTime ?? DateTime.now(); // <-- используем переданный день

  final parts = timeStr.split(':');
  final hour = int.parse(parts[0]);
  final minute = int.parse(parts[1]);

  return DateTime(
    base.year,
    base.month,
    base.day,
    hour,
    minute,
  );
}

DateTime addMinutesFree(
  DateTime dateTime,
  int minutes,
) {
  return dateTime.add(Duration(minutes: minutes));
}

bool isToday(DateTime date) {
  DateTime now = DateTime.now();
  return date.year == now.year &&
      date.month == now.month &&
      date.day == now.day;
}

bool isTomorrow(DateTime date) {
  DateTime now = DateTime.now();
  DateTime tomorrow =
      DateTime(now.year, now.month, now.day).add(Duration(days: 1));
  return date.year == tomorrow.year &&
      date.month == tomorrow.month &&
      date.day == tomorrow.day;
}

String getPositiveTimeDifferenceString(DateTime? supabaseTimestamp) {
  if (supabaseTimestamp == null) return '00:00';

  final now = DateTime.now(); // локальное время
  final diff = now.difference(supabaseTimestamp);

  if (diff.isNegative) return '00:00';

  const maxSeconds = 90 * 60; // 90 минут = 5400 секунд

  final totalSeconds =
      diff.inSeconds > maxSeconds ? maxSeconds : diff.inSeconds;

  final minutes = totalSeconds ~/ 60;
  final seconds = totalSeconds % 60;

  final formattedMinutes = minutes.toString().padLeft(2, '0');
  final formattedSeconds = seconds.toString().padLeft(2, '0');

  return '$formattedMinutes:$formattedSeconds';
}

String formatDurationBetweenTimestamps(
  DateTime start,
  DateTime end,
) {
  final duration = end.difference(start);
  final totalMinutes = duration.inMinutes;

  if (totalMinutes <= 0) {
    return '0 минут';
  }

  final hours = totalMinutes ~/ 60;
  final minutes = totalMinutes % 60;

  if (hours > 0 && minutes > 0) {
    return '$hours ${_pluralize(hours, "час", "часа", "часов")} $minutes ${_pluralize(minutes, "минута", "минуты", "минут")}';
  } else if (hours > 0) {
    return '$hours ${_pluralize(hours, "час", "часа", "часов")}';
  } else {
    return '$minutes ${_pluralize(minutes, "минута", "минуты", "минут")}';
  }
}

String _pluralize(int number, String one, String few, String many) {
  if (number % 10 == 1 && number % 100 != 11) {
    return one;
  } else if ([2, 3, 4].contains(number % 10) &&
      ![12, 13, 14].contains(number % 100)) {
    return few;
  } else {
    return many;
  }
}

String gameTime(
  DateTime start,
  DateTime end,
) {
  final duration = end.difference(start);
  var totalMinutes = duration.inMinutes;

  if (totalMinutes <= 0) {
    return '0 минут';
  }

  // максимум 90 минут
  if (totalMinutes > 90) totalMinutes = 90;

  final hours = totalMinutes ~/ 60;
  final minutes = totalMinutes % 60;

  if (hours > 0 && minutes > 0) {
    return '$hours ${_pluralize(hours, "час", "часа", "часов")} '
        '$minutes ${_pluralize(minutes, "минута", "минуты", "минут")}';
  } else if (hours > 0) {
    return '$hours ${_pluralize(hours, "час", "часа", "часов")}';
  } else {
    return '$minutes ${_pluralize(minutes, "минута", "минуты", "минут")}';
  }
}

dynamic parseScore(String score) {
  final parts = score.split(':');
  if (parts.length != 2) {
    throw FormatException('Ожидается формат вроде "5:4"');
  }

  final first = int.tryParse(parts[0]);
  final second = int.tryParse(parts[1]);

  if (first == null || second == null) {
    throw FormatException('Счёт должен содержать только цифры');
  }

  final result = <String, dynamic>{
    'first_score': first,
    'second_score': second,
  };

  if (first > second) {
    result['first_isWin'] = true;
  } else if (second > first) {
    result['second_isWin'] = true;
  }

  return result;
}

String formatSetList(List<String> sets) {
  final firstScores = <String>[];
  final secondScores = <String>[];

  for (final set in sets) {
    final parts = set.split(':');
    if (parts.length != 2) {
      throw FormatException(
          'Неверный формат сета: $set. Ожидается формат "5:4"');
    }

    final first = parts[0];
    final second = parts[1];

    firstScores.add(first);
    secondScores.add(second);
  }

  return '${firstScores.join(':')},${secondScores.join(':')}';
}

List<dynamic> getInventorySlots1Hour(
  InventoryRow inventory,
  List<PurchasesRow> purchases,
  DateTime selectedDate,
  String hoursRequired,
) {
  final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
  String selectedDayStr = daysOfWeek[selectedDate.weekday - 1];

  List<String> expandDays(String daysRaw) {
    final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    List<String> result = [];
    daysRaw = daysRaw
        .replaceAll('–', '-')
        .replaceAll('—', '-')
        .replaceAll('−', '-')
        .replaceAll(' ', '');
    if (daysRaw.contains('-')) {
      var parts = daysRaw.split('-');
      if (parts.length != 2 ||
          !daysOfWeek.contains(parts[0]) ||
          !daysOfWeek.contains(parts[1])) return [];
      int startIdx = daysOfWeek.indexOf(parts[0]);
      int endIdx = daysOfWeek.indexOf(parts[1]);
      if (startIdx <= endIdx) {
        result = daysOfWeek.sublist(startIdx, endIdx + 1);
      } else {
        result =
            daysOfWeek.sublist(startIdx) + daysOfWeek.sublist(0, endIdx + 1);
      }
    } else if (daysRaw.contains(',')) {
      result = daysRaw.split(',').where((d) => daysOfWeek.contains(d)).toList();
    } else {
      if (daysOfWeek.contains(daysRaw)) {
        result = [daysRaw];
      }
    }
    return result;
  }

  List<Map<String, dynamic>> allSlots = [];

  final regex = RegExp(r'([А-Яа-я,–\-\—− ]+)\s+(\d{2}:\d{2})-(\d{2}:\d{2})');
  final matches = regex.allMatches(inventory.schedule ?? '');

  int hours =
      (hoursRequired == 'Весь день') ? -1 : int.tryParse(hoursRequired) ?? 1;
  int quantity = inventory.quantity ?? 1;

  bool isToday = DateTime.now().year == selectedDate.year &&
      DateTime.now().month == selectedDate.month &&
      DateTime.now().day == selectedDate.day;
  DateTime now = DateTime.now();

  for (final match in matches) {
    String daysRaw = match.group(1)!;
    String from = match.group(2)!;
    String to = match.group(3)!;

    List<String> activeDays = expandDays(daysRaw);
    if (!activeDays.contains(selectedDayStr)) continue;

    DateTime startTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      int.parse(from.split(':')[0]),
      int.parse(from.split(':')[1]),
    );

    DateTime endTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      int.parse(to.split(':')[0]),
      int.parse(to.split(':')[1]),
    );

    DateTime slotTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      startTime.hour,
    );

    while (slotTime.isBefore(endTime)) {
      DateTime slotEnd =
          (hours == -1) ? endTime : slotTime.add(Duration(hours: hours));
      if (slotEnd.isAfter(endTime)) break;

      // ✅ убираем все слоты, которые уже начались
      if (isToday && slotTime.isBefore(now)) {
        slotTime = slotTime.add(const Duration(hours: 1));
        continue;
      }

      int usedQuantity = purchases.where((p) {
        if (p.isInventoryStart == null || p.isInventoryEnd == null) {
          return false;
        }
        final start = p.isInventoryStart!;
        final end = p.isInventoryEnd!;
        return start.isBefore(slotEnd) && end.isAfter(slotTime);
      }).length;

      bool isBusy = usedQuantity >= quantity;

      allSlots.add(
        isBusy
            ? {
                'time': '${slotTime.hour.toString().padLeft(2, '0')}:00',
                'busy': true,
              }
            : {
                'time': '${slotTime.hour.toString().padLeft(2, '0')}:00',
              },
      );

      slotTime = slotTime.add(const Duration(hours: 1));
    }
  }

  allSlots.sort((a, b) => int.parse(a['time'].split(':')[0])
      .compareTo(int.parse(b['time'].split(':')[0])));

  return allSlots;
}

List<DateTime> getNext14Dates() {
  final now = DateTime.now();
  return List.generate(14, (index) {
    return DateTime(now.year, now.month, now.day).add(Duration(days: index));
  });
}

DateTime getTodayDateOnly() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

dynamic getWeekdayAndDayJson(DateTime inputDate) {
  const weekdayMap = {
    1: 'Пн',
    2: 'Вт',
    3: 'Ср',
    4: 'Чт',
    5: 'Пт',
    6: 'Сб',
    7: 'Вс',
  };

  return {
    'weekday': weekdayMap[inputDate.weekday], // день недели
    'day': inputDate.day, // число месяца
  };
}

bool isPastDateTime(
  DateTime? date,
  DateTime? time,
) {
  if (date == null || time == null) return false;

  final combined = DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
    time.second,
  );
  return combined.isBefore(DateTime.now());
}

DateTime getFutureDate(int monthsToAdd) {
  final now = DateTime.now();
  return DateTime(now.year, now.month + monthsToAdd, now.day);
}

int getAvailableRentalHours(
  String? schedule,
  DateTime? selectedDate,
  String? hoursRequired,
  String? selectedTime,
) {
  if (schedule == null ||
      selectedDate == null ||
      hoursRequired == null ||
      selectedTime == null) {
    return 0;
  }

  final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
  String selectedDayStr = daysOfWeek[selectedDate.weekday - 1];

  DateTime? fromTimeString(DateTime date, String timeStr) {
    try {
      final parts = timeStr.split(':');
      if (parts.length != 2) return null;
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      return DateTime(
        date.year,
        date.month,
        date.day,
        hour,
        minute,
      );
    } catch (e) {
      return null;
    }
  }

  List<String> expandDays(String daysRaw) {
    final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    List<String> result = [];

    daysRaw = daysRaw
        .replaceAll('–', '-')
        .replaceAll('—', '-')
        .replaceAll('−', '-')
        .replaceAll(' ', '');

    if (daysRaw.contains('-')) {
      var parts = daysRaw.split('-');
      if (parts.length != 2 ||
          !daysOfWeek.contains(parts[0]) ||
          !daysOfWeek.contains(parts[1])) return [];
      int startIdx = daysOfWeek.indexOf(parts[0]);
      int endIdx = daysOfWeek.indexOf(parts[1]);
      if (startIdx <= endIdx) {
        result = daysOfWeek.sublist(startIdx, endIdx + 1);
      } else {
        result =
            daysOfWeek.sublist(startIdx) + daysOfWeek.sublist(0, endIdx + 1);
      }
    } else if (daysRaw.contains(',')) {
      result = daysRaw.split(',').where((d) => daysOfWeek.contains(d)).toList();
    } else {
      if (daysOfWeek.contains(daysRaw)) {
        result = [daysRaw];
      }
    }

    return result;
  }

  final regex = RegExp(r'([А-Яа-я,–\-\—− ]+)\s+(\d{2}:\d{2})-(\d{2}:\d{2})');
  final matches = regex.allMatches(schedule);

  DateTime? selectedDateTime = fromTimeString(selectedDate, selectedTime);
  if (selectedDateTime == null) return 0;

  for (final match in matches) {
    String daysRaw = match.group(1)!;
    String from = match.group(2)!;
    String to = match.group(3)!;

    List<String> activeDays = expandDays(daysRaw);
    if (!activeDays.contains(selectedDayStr)) continue;

    DateTime? start = fromTimeString(selectedDate, from);
    DateTime? end = fromTimeString(selectedDate, to);

    if (start == null || end == null) continue;

    if (selectedDateTime.isBefore(start) || selectedDateTime.isAfter(end)) {
      continue;
    }

    int available = end.difference(selectedDateTime).inMinutes ~/ 60;

    if (hoursRequired == 'Весь день') {
      return available;
    } else {
      int required = int.tryParse(hoursRequired) ?? 0;
      return available >= required ? required : available;
    }
  }

  return 0;
}

String formatHour(int hour) {
  final lastTwo = hour % 100;
  final last = hour % 10;

  String suffix;
  if (lastTwo >= 11 && lastTwo <= 14) {
    suffix = 'часов';
  } else if (last == 1) {
    suffix = 'час';
  } else if (last >= 2 && last <= 4) {
    suffix = 'часа';
  } else {
    suffix = 'часов';
  }

  return '$hour $suffix';
}

String formatDayMonth(DateTime date) {
  const monthNames = [
    '', // заглушка для индекса 0
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря',
  ];

  final day = date.day;
  final month = monthNames[date.month];

  return '$day $month';
}

String addHours(
  String? time,
  int? hoursToAdd,
) {
  final parts = (time ?? '00:00').split(':');
  final int hour = int.tryParse(parts[0]) ?? 0;
  final int minute = int.tryParse(parts[1]) ?? 0;

  final dateTime = DateTime(2000, 1, 1, hour, minute);

  final newDateTime = dateTime.add(Duration(hours: hoursToAdd ?? 0));

  final newHour = newDateTime.hour.toString().padLeft(2, '0');
  final newMinute = newDateTime.minute.toString().padLeft(2, '0');

  return '$newHour:$newMinute';
}

DateTime combineDateAndTime(
  DateTime date,
  String time,
) {
  // Если null
  if (time == null) {
    return DateTime(date.year, date.month, date.day, 0, 0, 0);
  }

  // Превращаем всё в строку
  final t = time.toString();

  // Извлекаем только числа и двоеточия
  final match = RegExp(r'(\d\d?):?(\d\d)?:?(\d\d)?').firstMatch(t);

  if (match == null) {
    return DateTime(date.year, date.month, date.day, 0, 0, 0);
  }

  final h = int.tryParse(match.group(1) ?? "0") ?? 0;
  final m = int.tryParse(match.group(2) ?? "0") ?? 0;
  final s = int.tryParse(match.group(3) ?? "0") ?? 0;

  return DateTime(date.year, date.month, date.day, h, m, s);
}

bool isTwoMinutesPassed(DateTime dateTime) {
  final now = DateTime.now();
  final difference = now.difference(dateTime);
  return difference.inMinutes >= 2;
}

List<DateTime> getUniqueDates(List<DateTime> inputList) {
  final Set<String> seenDates = {};
  final List<DateTime> uniqueDates = [];

  for (final dateTime in inputList) {
    final dateOnly = DateTime(dateTime.year, dateTime.month, dateTime.day);
    final key = dateOnly.toIso8601String();

    if (!seenDates.contains(key)) {
      seenDates.add(key);
      uniqueDates.add(dateOnly);
    }
  }

  return uniqueDates;
}

String formatDateTimeChat(DateTime inputDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final input = DateTime(inputDate.year, inputDate.month, inputDate.day);

  final difference = today.difference(input).inDays;

  if (difference == 0) {
    // Сегодня
    return 'Сегодня';
  } else if (difference == 1) {
    // Вчера
    return 'Вчера';
  } else if (difference < 7 &&
      difference > 1 &&
      input.weekday < today.weekday) {
    // В пределах текущей недели
    const weekdays = {
      DateTime.monday: 'Пн',
      DateTime.tuesday: 'Вт',
      DateTime.wednesday: 'Ср',
      DateTime.thursday: 'Чт',
      DateTime.friday: 'Пт',
      DateTime.saturday: 'Сб',
      DateTime.sunday: 'Вс',
    };
    return weekdays[input.weekday]!;
  } else {
    // Более недели назад или точно неделя назад
    return DateFormat('dd.MM.yyyy').format(inputDate);
  }
}

String formatDateTimeChatCopy(DateTime inputDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final input = DateTime(inputDate.year, inputDate.month, inputDate.day);

  final difference = today.difference(input).inDays;

  final dayMonth = DateFormat('d MMMM', 'ru').format(inputDate);

  if (difference == 0) {
    // Сегодня
    return 'Сегодня, $dayMonth';
  } else if (difference == 1) {
    // Вчера
    return 'Вчера, $dayMonth';
  } else if (difference < 7) {
    // В пределах недели
    const weekdays = {
      DateTime.monday: 'Пн',
      DateTime.tuesday: 'Вт',
      DateTime.wednesday: 'Ср',
      DateTime.thursday: 'Чт',
      DateTime.friday: 'Пт',
      DateTime.saturday: 'Сб',
      DateTime.sunday: 'Вс',
    };
    return '${weekdays[input.weekday]!}, $dayMonth';
  } else {
    // Более недели назад
    return DateFormat('dd.MM.yyyy').format(inputDate);
  }
}

String formatDateTimeChatHours(DateTime inputDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final input = DateTime(inputDate.year, inputDate.month, inputDate.day);

  final difference = today.difference(input).inDays;

  if (difference == 0) {
    // Сегодня — вернуть время
    return DateFormat('HH:mm').format(inputDate);
  } else if (difference == 1) {
    // Вчера
    return 'Вчера';
  } else if (difference < 7 &&
      difference > 1 &&
      input.weekday < today.weekday) {
    // В пределах текущей недели
    const weekdays = {
      DateTime.monday: 'Пн',
      DateTime.tuesday: 'Вт',
      DateTime.wednesday: 'Ср',
      DateTime.thursday: 'Чт',
      DateTime.friday: 'Пт',
      DateTime.saturday: 'Сб',
      DateTime.sunday: 'Вс',
    };
    return weekdays[input.weekday]!;
  } else {
    // Более недели назад или ровно неделя назад
    return DateFormat('dd.MM.yyyy').format(inputDate);
  }
}

DateTime extractDateOnly(DateTime dateTime) {
  return DateTime(dateTime.year, dateTime.month, dateTime.day);
}

int getAverageGamesPerWeek(List<GamesRow> games) {
  if (games.isEmpty) return 0;

  // Фильтруем те, у кого дата null
  final filteredGames = games.where((g) => g.date != null).toList();
  if (filteredGames.isEmpty) return 0;

  // Сортировка по дате, с null safety
  filteredGames.sort((a, b) => a.date!.compareTo(b.date!));

  final startDate = filteredGames.first.date!;
  final endDate = DateTime.now();

  final totalDays = endDate.difference(startDate).inDays + 1;
  final totalWeeks = totalDays / 7;

  if (totalWeeks == 0) return filteredGames.length;

  return (filteredGames.length / totalWeeks).round();
}

String pluralizeParticipants(int count) {
  final mod10 = count % 10;
  final mod100 = count % 100;

  String suffix;

  if (mod100 >= 11 && mod100 <= 14) {
    suffix = 'участников';
  } else if (mod10 == 1) {
    suffix = 'участник';
  } else if (mod10 >= 2 && mod10 <= 4) {
    suffix = 'участника';
  } else {
    suffix = 'участников';
  }

  return '$count $suffix';
}

List<int> combineUnreadMessages(
  List<int> list1,
  List<int> list2,
) {
  return [...list1, ...list2];
}

String formatDateTimeString(DateTime dateTime) {
  const months = [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря'
  ];

  final day = dateTime.day;
  final monthName = months[dateTime.month - 1];

  // Форматируем время с ведущими нулями
  final hours = dateTime.hour.toString().padLeft(2, '0');
  final minutes = dateTime.minute.toString().padLeft(2, '0');

  return '$day $monthName, $hours:$minutes';
}

int getWinnerByTimeWins(List<String> scores) {
  if (scores.isEmpty) {
    return 0; // Нет данных — нет победителя
  }

  int wins1 = 0;
  int wins2 = 0;

  for (final score in scores) {
    final parts = score.split(':');
    if (parts.length != 2) {
      continue; // Пропускаем некорректный формат
    }

    final s1 = int.tryParse(parts[0].trim()) ?? 0;
    final s2 = int.tryParse(parts[1].trim()) ?? 0;

    if (s1 > s2) {
      wins1++;
    } else if (s2 > s1) {
      wins2++;
    }
    // Ничьи в тайме не учитываем
  }

  if (wins1 > wins2) {
    return 1;
  } else if (wins2 > wins1) {
    return 2;
  } else {
    return 0; // Ничья по таймам
  }
}

int getAverageScoreForTeam(
  List<String> scores,
  int? team,
) {
  if (scores.isEmpty || (team != 1 && team != 2)) {
    return 0; // Нет данных или неверный номер команды
  }

  int total = 0;
  int count = 0;

  for (final score in scores) {
    final parts = score.split(':');
    if (parts.length != 2) {
      continue; // пропускаем неправильный формат
    }

    final s1 = int.tryParse(parts[0].trim()) ?? 0;
    final s2 = int.tryParse(parts[1].trim()) ?? 0;

    total += (team == 1 ? s1 : s2);
    count++;
  }

  if (count == 0) return 0;

  return (total / count).round();
}

String formatRuDate(DateTime date) {
  const months = [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря'
  ];

  return '${date.day} ${months[date.month - 1]} ${date.year}';
}

bool? checkPeriod(
  String period,
  DateTime dateTime,
) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(Duration(days: 1));

  switch (period.toLowerCase()) {
    case 'сегодня':
      return dateTime.year == today.year &&
          dateTime.month == today.month &&
          dateTime.day == today.day;

    case 'вчера':
      return dateTime.year == yesterday.year &&
          dateTime.month == yesterday.month &&
          dateTime.day == yesterday.day;

    case 'неделя':
      final weekAgo = now.subtract(Duration(days: 7));
      return dateTime.isAfter(weekAgo) &&
          dateTime.isBefore(now.add(Duration(seconds: 1)));

    case 'месяц':
      final monthAgo = now.subtract(Duration(days: 30));
      return dateTime.isAfter(monthAgo) &&
          dateTime.isBefore(now.add(Duration(seconds: 1)));

    default:
      return false; // если period не распознан
  }
}

bool isSameDay(
  DateTime d1,
  DateTime d2,
) {
  return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
}

int uniqueCount(List<int> numbers) {
  return numbers.toSet().length;
}

int daysPassed(DateTime inputDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final input = DateTime(inputDate.year, inputDate.month, inputDate.day);

  return today.difference(input).inDays;
}

int calculateAverageInt(List<int> numbers) {
  if (numbers.isEmpty) return 0; // защита от деления на 0
  int sum = numbers.reduce((a, b) => a + b);
  return (sum / numbers.length).round(); // округляем до ближайшего целого
}

int maxWinningStreak(List<GamePlayerRow> games) {
  if (games.isEmpty) return 0;

  // Сортируем игры по дате окончания, пропуская null
  games.sort((a, b) {
    final aDate = a.isEndDateTime;
    final bDate = b.isEndDateTime;

    if (aDate == null && bDate == null) return 0;
    if (aDate == null) return 1; // null в конец
    if (bDate == null) return -1;

    return aDate.compareTo(bDate);
  });

  int maxStreak = 0;
  int currentStreak = 0;

  for (var game in games) {
    if (game.isWinner == true) {
      currentStreak++;
      if (currentStreak > maxStreak) {
        maxStreak = currentStreak;
      }
    } else {
      currentStreak = 0;
    }
  }

  return maxStreak;
}

String formatDate(DateTime date) {
  // Локализация на русский
  final formatter = DateFormat("d MMMM yyyy", "ru_RU");
  return formatter.format(date);
}

String formatTraining(int count) {
  final mod10 = count % 10;
  final mod100 = count % 100;

  String word;
  if (mod100 >= 11 && mod100 <= 14) {
    word = "тренировок";
  } else if (mod10 == 1) {
    word = "тренировка";
  } else if (mod10 >= 2 && mod10 <= 4) {
    word = "тренировки";
  } else {
    word = "тренировок";
  }

  return "$count $word";
}

int countDatesInCurrentMonth(List<DateTime> dates) {
  if (dates.isEmpty) return 0;

  final now = DateTime.now();
  final currentMonth = now.month;
  final currentYear = now.year;

  return dates
      .where((date) => date.month == currentMonth && date.year == currentYear)
      .length;
}

int fullMonthsPassed(DateTime pastDate) {
  final now = DateTime.now();

  int yearDiff = now.year - pastDate.year;
  int monthDiff = now.month - pastDate.month;

  int totalMonths = yearDiff * 12 + monthDiff;

  // если день в текущем месяце еще не достиг даты pastDate -> месяц не полный
  if (now.day < pastDate.day) {
    totalMonths -= 1;
  }

  return totalMonths < 0 ? 0 : totalMonths;
}

DateTime parseTimeString(String timeString) {
  final parts = timeString.split(':');
  if (parts.length != 2) {
    throw FormatException('Неверный формат времени. Ожидается hh:mm');
  }

  final hour = int.parse(parts[0]);
  final minute = int.parse(parts[1]);

  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day, hour, minute);
}

DateTime? getDateTimeFromSchedule(
  String schedule,
  int number,
) {
  final dayMap = {
    'Пн': 1,
    'Вт': 2,
    'Ср': 3,
    'Чт': 4,
    'Пт': 5,
    'Сб': 6,
    'Вс': 7
  };
  final parts = schedule.split(',').map((s) => s.trim()).toList();
  final times = List<DateTime?>.filled(14, null); // 7 дней * 2 (start/end)

  for (var part in parts) {
    final match = RegExp(
            r'([ПнВтСрЧтПтСбВс]+)(?:-([ПнВтСрЧтПтСбВс]+))?\s(\d{2}:\d{2})-(\d{2}:\d{2})')
        .firstMatch(part);
    if (match != null) {
      final startDay = match.group(1)!;
      final endDay = match.group(2) ?? startDay;
      final startTime = match.group(3)!;
      final endTime = match.group(4)!;

      final startHour = int.parse(startTime.split(':')[0]);
      final startMinute = int.parse(startTime.split(':')[1]);
      final endHour = int.parse(endTime.split(':')[0]);
      final endMinute = int.parse(endTime.split(':')[1]);

      final startIndex = dayMap[startDay]! - 1;
      final endIndex = dayMap[endDay]! - 1;

      for (int i = startIndex; i <= endIndex; i++) {
        times[i * 2] = DateTime(1970, 1, 1, startHour, startMinute); // start
        times[i * 2 + 1] = DateTime(1970, 1, 1, endHour, endMinute); // end
      }
    }
  }

  if (number < 1 || number > 14) return null;
  return times[number - 1];
}

bool isDayInSchedule(
  String schedule,
  int dayNumber,
) {
  final dayMap = {
    1: 'Пн',
    2: 'Вт',
    3: 'Ср',
    4: 'Чт',
    5: 'Пт',
    6: 'Сб',
    7: 'Вс'
  };
  final parts = schedule.split(',').map((s) => s.trim()).toList();

  for (var part in parts) {
    final match = RegExp(
            r'([ПнВтСрЧтПтСбВс]+)(?:-([ПнВтСрЧтПтСбВс]+))?\s\d{2}:\d{2}-\d{2}:\d{2}')
        .firstMatch(part);
    if (match != null) {
      final startDay = match.group(1)!;
      final endDay = match.group(2);

      // индекс дня (1–7)
      final startIndex =
          dayMap.entries.firstWhere((e) => e.value == startDay).key;
      final endIndex = endDay != null
          ? dayMap.entries.firstWhere((e) => e.value == endDay).key
          : startIndex;

      if (dayNumber >= startIndex && dayNumber <= endIndex) {
        return true;
      }
    }
  }
  return false;
}

CourtRow? getAvailableCourtForDateTime(
  List<CourtRow> courts,
  List<GamesRow> games,
  List<CourtReservesRow> reserves,
  DateTime targetDateTime,
) {
  // Функция для преобразования PostgresTime в DateTime
  DateTime postgresTimeToDateTime(DateTime date, PostgresTime time) {
    final timeParts = time.toString().split(':');
    final hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);
    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  // Функция для расшифровки дней недели
  List<String> expandDays(String daysRaw) {
    final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    List<String> result = [];

    daysRaw = daysRaw
        .replaceAll('–', '-')
        .replaceAll('—', '-')
        .replaceAll('−', '-')
        .replaceAll(' ', '');

    if (daysRaw.contains('-')) {
      var parts = daysRaw.split('-');
      if (parts.length != 2 ||
          !daysOfWeek.contains(parts[0]) ||
          !daysOfWeek.contains(parts[1])) return [];
      int startIdx = daysOfWeek.indexOf(parts[0]);
      int endIdx = daysOfWeek.indexOf(parts[1]);
      if (startIdx <= endIdx) {
        result = daysOfWeek.sublist(startIdx, endIdx + 1);
      } else {
        result =
            daysOfWeek.sublist(startIdx) + daysOfWeek.sublist(0, endIdx + 1);
      }
    } else if (daysRaw.contains(',')) {
      result = daysRaw.split(',').where((d) => daysOfWeek.contains(d)).toList();
    } else {
      if (daysOfWeek.contains(daysRaw)) {
        result = [daysRaw];
      }
    }

    return result;
  }

  // Получаем день недели для целевой даты
  final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
  String targetDayStr = daysOfWeek[targetDateTime.weekday - 1];

  // Определяем временной слот (90 минут)
  DateTime slotStart = targetDateTime.copyWith(
    second: 0,
    millisecond: 0,
    microsecond: 0,
  );
  DateTime slotEnd = slotStart.add(const Duration(minutes: 90));

  // Проверяем каждый корт на доступность
  for (var court in courts) {
    String schedule = court.schedule ?? '';
    final regex = RegExp(r'([А-Яа-я,–\-\—− ]+)\s+(\d{2}:\d{2})-(\d{2}:\d{2})');
    final matches = regex.allMatches(schedule);

    bool isCourtAvailable = false;

    // Проверяем, работает ли корт в это время по расписанию
    for (final match in matches) {
      String daysRaw = match.group(1)!;
      String from = match.group(2)!;
      String to = match.group(3)!;

      List<String> activeDays = expandDays(daysRaw);
      if (!activeDays.contains(targetDayStr)) continue;

      // Время работы корта в этот день
      DateTime courtStartTime = DateTime(
        targetDateTime.year,
        targetDateTime.month,
        targetDateTime.day,
        int.parse(from.split(':')[0]),
        int.parse(from.split(':')[1]),
      );

      DateTime courtEndTime = DateTime(
        targetDateTime.year,
        targetDateTime.month,
        targetDateTime.day,
        int.parse(to.split(':')[0]),
        int.parse(to.split(':')[1]),
      );

      // Проверяем, попадает ли запрашиваемое время в рабочие часы корта
      if (slotStart.isAfter(courtStartTime) && slotEnd.isBefore(courtEndTime)) {
        isCourtAvailable = true;
        break;
      }
    }

    if (!isCourtAvailable) continue;

    // Проверяем конфликты с играми
    bool gameConflict = games.any((g) {
      if (g.isEnded == true || g.isCanceled == true) return false;
      if (g.date == null || g.time == null) return false;
      if (g.court != court.id) return false;

      DateTime gameStart = postgresTimeToDateTime(g.date!, g.time!);
      DateTime gameEnd = gameStart.add(const Duration(minutes: 90));

      // Проверяем пересечение временных интервалов
      return !(gameEnd.isBefore(slotStart) || gameStart.isAfter(slotEnd));
    });

    if (gameConflict) continue;

    // Проверяем конфликты с резервами
    bool reserveConflict = reserves.any((r) {
      if (r.isEnded == true || r.isCanceled == true) return false;
      if (r.date == null || r.timeStart == null || r.timeEnd == null)
        return false;
      if (r.court != court.id) return false;

      DateTime resStart = postgresTimeToDateTime(r.date!, r.timeStart!);
      DateTime resEnd = postgresTimeToDateTime(r.date!, r.timeEnd!);

      // Проверяем пересечение временных интервалов
      return !(resEnd.isBefore(slotStart) || resStart.isAfter(slotEnd));
    });

    if (!reserveConflict) {
      // Возвращаем первый свободный корт
      return court;
    }
  }

  // Если свободных кортов не найдено
  return null;
}

List<dynamic> getTrainerSlots1Hour(
  String schedule,
  List<PurchasesRow> purchases,
  List<GamesRow> games,
  List<CourtReservesRow> reserves,
  List<CourtRow> courts,
  List<TrainerBlocksRow> trainerBlocks,
  DateTime selectedDate,
) {
  final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
  String selectedDayStr = daysOfWeek[selectedDate.weekday - 1];

  // Функция для преобразования PostgresTime в DateTime
  DateTime _postgresTimeToDateTime(PostgresTime postgresTime, DateTime date) {
    String timeString = postgresTime.toString();
    List<String> parts = timeString.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(parts[0]),
      parts.length > 1 ? int.parse(parts[1]) : 0,
    );
  }

  // Функция для преобразования строки времени в DateTime
  DateTime _timeStringToDateTime(String timeString, DateTime date) {
    List<String> parts = timeString.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  List<String> expandDays(String daysRaw) {
    final daysOfWeek = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    List<String> result = [];

    daysRaw = daysRaw
        .replaceAll('–', '-')
        .replaceAll('—', '-')
        .replaceAll('−', '-')
        .replaceAll(' ', '');

    if (daysRaw.contains('-')) {
      var parts = daysRaw.split('-');
      if (parts.length != 2 ||
          !daysOfWeek.contains(parts[0]) ||
          !daysOfWeek.contains(parts[1])) return [];
      int startIdx = daysOfWeek.indexOf(parts[0]);
      int endIdx = daysOfWeek.indexOf(parts[1]);
      if (startIdx <= endIdx) {
        result = daysOfWeek.sublist(startIdx, endIdx + 1);
      } else {
        result =
            daysOfWeek.sublist(startIdx) + daysOfWeek.sublist(0, endIdx + 1);
      }
    } else if (daysRaw.contains(',')) {
      result = daysRaw.split(',').where((d) => daysOfWeek.contains(d)).toList();
    } else {
      if (daysOfWeek.contains(daysRaw)) {
        result = [daysRaw];
      }
    }

    return result;
  }

  List<Map<String, dynamic>> allSlots = [];

  final regex = RegExp(r'([А-Яа-я,–\-\—− ]+)\s+(\d{2}:\d{2})-(\d{2}:\d{2})');
  final matches = regex.allMatches(schedule);

  bool isToday = DateTime.now().year == selectedDate.year &&
      DateTime.now().month == selectedDate.month &&
      DateTime.now().day == selectedDate.day;
  DateTime now = DateTime.now();

  for (final match in matches) {
    String daysRaw = match.group(1)!;
    String from = match.group(2)!;
    String to = match.group(3)!;

    List<String> activeDays = expandDays(daysRaw);
    if (!activeDays.contains(selectedDayStr)) continue;

    DateTime startTime = _timeStringToDateTime(from, selectedDate);
    DateTime endTime = _timeStringToDateTime(to, selectedDate);

    // Берём стартовое время с учётом минут
    DateTime slotTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      startTime.hour,
      startTime.minute,
    );

    // Если начало не на "ровном" часу — двигаем на следующий час
    if (slotTime.minute > 0) {
      slotTime = DateTime(
        slotTime.year,
        slotTime.month,
        slotTime.day,
        slotTime.hour + 1,
      );
    }

    while (slotTime.isBefore(endTime)) {
      DateTime slotEnd = slotTime.add(const Duration(hours: 1));

      if (slotEnd.isAfter(endTime)) break;

      if (isToday && slotEnd.isBefore(now)) {
        slotTime = slotTime.add(const Duration(hours: 1));
        continue;
      }

      // Проверка блокировок тренера
      bool isTrainerBlocked = trainerBlocks.any((block) {
        if (block.date == null) return false;

        if (block.date!.year != selectedDate.year ||
            block.date!.month != selectedDate.month ||
            block.date!.day != selectedDate.day) {
          return false;
        }

        if (block.isAllDay == true) return true;

        if (block.timeStart == null || block.timeEnd == null) return false;

        DateTime blockStart =
            _postgresTimeToDateTime(block.timeStart!, selectedDate);
        DateTime blockEnd =
            _postgresTimeToDateTime(block.timeEnd!, selectedDate);

        return blockStart.isBefore(slotEnd) && blockEnd.isAfter(slotTime);
      });

      if (isTrainerBlocked) {
        allSlots.add({
          'time': '${slotTime.hour.toString().padLeft(2, '0')}:00',
          'busy': true,
        });
        slotTime = slotTime.add(const Duration(hours: 1));
        continue;
      }

      // Проверка занятости тренера (purchases)
      bool isTrainerBusy = purchases.any((p) {
        if (p.isTrainerDateTime == null) return false;
        DateTime trainerStart = p.isTrainerDateTime!;
        DateTime trainerEnd = trainerStart.add(const Duration(hours: 1));
        return trainerStart.isBefore(slotEnd) && trainerEnd.isAfter(slotTime);
      });

      // Проверка занятости кортов
      bool areAllCourtsBusy = true;
      for (var court in courts) {
        bool isCourtBusy = games.any((game) {
          if (game.date == null ||
              game.time == null ||
              game.court != court.id) {
            return false;
          }
          if (game.date!.year != selectedDate.year ||
              game.date!.month != selectedDate.month ||
              game.date!.day != selectedDate.day) {
            return false;
          }

          DateTime gameStart =
              _postgresTimeToDateTime(game.time!, selectedDate);
          DateTime gameEnd = gameStart.add(const Duration(minutes: 90));

          return gameStart.isBefore(slotEnd) && gameEnd.isAfter(slotTime);
        });

        if (!isCourtBusy) {
          isCourtBusy = reserves.any((reserve) {
            if (reserve.date == null ||
                reserve.timeStart == null ||
                reserve.timeEnd == null ||
                reserve.court != court.id) {
              return false;
            }
            if (reserve.date!.year != selectedDate.year ||
                reserve.date!.month != selectedDate.month ||
                reserve.date!.day != selectedDate.day) {
              return false;
            }

            DateTime reserveStart =
                _postgresTimeToDateTime(reserve.timeStart!, selectedDate);
            DateTime reserveEnd =
                _postgresTimeToDateTime(reserve.timeEnd!, selectedDate);

            return reserveStart.isBefore(slotEnd) &&
                reserveEnd.isAfter(slotTime);
          });
        }

        if (!isCourtBusy) {
          areAllCourtsBusy = false;
          break;
        }
      }

      bool isBusy = isTrainerBusy || areAllCourtsBusy;

      allSlots.add(
        isBusy
            ? {
                'time': '${slotTime.hour.toString().padLeft(2, '0')}:00',
                'busy': true,
              }
            : {
                'time': '${slotTime.hour.toString().padLeft(2, '0')}:00',
              },
      );

      slotTime = slotTime.add(const Duration(hours: 1));
    }
  }

  allSlots.sort((a, b) => int.parse(a['time'].split(':')[0])
      .compareTo(int.parse(b['time'].split(':')[0])));

  return allSlots;
}

String formatWithWord(
  int number,
  String type,
) {
  String word;

  String getWord(int number, String one, String few, String many) {
    int n = number % 100;
    if (n >= 11 && n <= 14) {
      return many;
    }
    switch (number % 10) {
      case 1:
        return one;
      case 2:
      case 3:
      case 4:
        return few;
      default:
        return many;
    }
  }

  switch (type) {
    case "court":
      word = getWord(number, "аренда корта", "аренды кортов", "аренд кортов");
      break;
    case "lesson":
      word = getWord(number, "занятие с тренером", "занятия с тренером",
          "занятий с тренером");
      break;
    case "month":
      word = getWord(number, "месяц", "месяца", "месяцев");
      break;
    default:
      word = "";
  }

  return "$number $word";
}

Color? parseHexColor(String? hexColor) {
  if (hexColor == null || hexColor.isEmpty) {
    return null;
  }

  // убираем # если есть
  String color = hexColor.replaceAll("#", "");

  // если без альфы, добавляем FF
  if (color.length == 6) {
    color = "FF$color";
  }

  try {
    return Color(int.parse(color, radix: 16));
  } catch (e) {
    return null;
  }
}

String parseSetList(String formatted) {
  final parts = formatted.split(',');
  if (parts.length != 2) {
    throw FormatException(
        'Неверный формат строки: $formatted. Ожидается формат вида "6:7:7,4:5:7"');
  }

  final firstScores = parts[0].split(':');
  final secondScores = parts[1].split(':');

  if (firstScores.length != secondScores.length) {
    throw FormatException(
        'Количество очков в левой и правой частях не совпадает');
  }

  final sets = <String>[];
  for (var i = 0; i < firstScores.length; i++) {
    sets.add('${firstScores[i]}:${secondScores[i]}');
  }

  // собираем в строку "6:4, 7:5, 7:7"
  return sets.join(', ');
}

String generateSchedulek(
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

String removeHash(String text) {
  return text.startsWith('#') ? text.substring(1) : text;
}

int? parseStringToInt(String input) {
  try {
    return int.parse(input);
  } catch (e) {
    // Если строку нельзя преобразовать в число, возвращаем null
    return null;
  }
}

String removeAtIfExists(String input) {
  if (input.startsWith('@')) {
    return input.substring(1);
  }
  return input;
}

String? timeUntilGame(
  DateTime? date,
  DateTime? time,
) {
  if (date == null || time == null) return null;

  final gameDateTime = DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
  );

  final now = DateTime.now();
  final difference = gameDateTime.difference(now);

  if (difference.isNegative) {
    return 'Игра началась';
  }

  final hours = difference.inHours;
  final minutes = difference.inMinutes;

  if (hours > 2) return null;

  String pluralizeRu(
    int number, {
    required String one,
    required String few,
    required String many,
  }) {
    final n = number % 100;
    if (n >= 11 && n <= 14) return many;

    switch (n % 10) {
      case 1:
        return one;
      case 2:
      case 3:
      case 4:
        return few;
      default:
        return many;
    }
  }

  if (hours >= 1) {
    return 'Игра через $hours ${pluralizeRu(
      hours,
      one: 'час',
      few: 'часа',
      many: 'часов',
    )}';
  }

  return 'Игра через $minutes ${pluralizeRu(
    minutes,
    one: 'минуту',
    few: 'минуты',
    many: 'минут',
  )}';
}

bool isDifference24HoursOrMore(
  DateTime? dbDate,
  DateTime? dbTime,
) {
  if (dbDate == null || dbTime == null) return false;

  // Создаём DateTime из date + time (локальное время)
  final combinedDateTime = DateTime(
    dbDate.year,
    dbDate.month,
    dbDate.day,
    dbTime.hour,
    dbTime.minute,
    dbTime.second,
  );

  // Текущая дата/время по Москве (UTC+3)
  final nowMoscow = DateTime.now().toUtc().add(const Duration(hours: 3));

  // Абсолютная разница
  final difference = nowMoscow.difference(combinedDateTime).abs();

  return difference >= const Duration(hours: 24);
}

bool isDifference2HoursOrMore(
  DateTime? dbDate,
  DateTime? dbTime,
) {
  if (dbDate == null || dbTime == null) return false;

  // Создаём DateTime из date + time (локальное время)
  final combinedDateTime = DateTime(
    dbDate.year,
    dbDate.month,
    dbDate.day,
    dbTime.hour,
    dbTime.minute,
    dbTime.second,
  );

  // Текущая дата/время по Москве (UTC+3)
  final nowMoscow = DateTime.now().toUtc().add(const Duration(hours: 3));

  // Абсолютная разница
  final difference = nowMoscow.difference(combinedDateTime).abs();

  return difference >= const Duration(hours: 2);
}

String clampTime(String time) {
  final parts = time.split(':');
  if (parts.length != 2) {
    throw FormatException('Неверный формат времени');
  }

  final hours = int.parse(parts[0]);
  final minutes = int.parse(parts[1]);

  final totalMinutes = hours * 60 + minutes;
  const maxMinutes = 1 * 60 + 30; // 1:30

  final clampedMinutes = totalMinutes > maxMinutes ? maxMinutes : totalMinutes;

  final resultHours = clampedMinutes ~/ 60;
  final resultMinutes = clampedMinutes % 60;

  return '${resultHours.toString().padLeft(2, '0')}:'
      '${resultMinutes.toString().padLeft(2, '0')}';
}

String pluralizeRu(
  int number,
  String one,
  String few,
  String many,
) {
  final n = number.abs() % 100;
  final n1 = n % 10;

  if (n > 10 && n < 20) return many;
  if (n1 == 1) return one;
  if (n1 >= 2 && n1 <= 4) return few;
  return many;
}

List<String> gameScoreToList(String formatted) {
  final parts = formatted.split(',');
  if (parts.length != 2) {
    throw FormatException(
        'Неверный формат строки: $formatted. Ожидается формат "5:7:6,4:5:3"');
  }

  final firstScores = parts[0].split(':');
  final secondScores = parts[1].split(':');

  if (firstScores.length != secondScores.length) {
    throw FormatException('Количество сетов не совпадает: $formatted');
  }

  final result = <String>[];
  for (var i = 0; i < firstScores.length; i++) {
    result.add('${firstScores[i]}:${secondScores[i]}');
  }

  return result;
}
