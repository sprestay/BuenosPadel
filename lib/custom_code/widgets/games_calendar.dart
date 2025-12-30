// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:table_calendar/table_calendar.dart';
import 'package:table_calendar/src/shared/utils.dart'
    as table_utils; // ✅ явный импорт isSameDay

class GamesCalendar extends StatefulWidget {
  final List<DateTime> gameDates;
  final double width;
  final double height;

  const GamesCalendar({
    super.key,
    required this.gameDates,
    required this.width,
    required this.height,
  });

  @override
  State<GamesCalendar> createState() => _GamesCalendarState();
}

class _GamesCalendarState extends State<GamesCalendar> {
  late final Set<DateTime> _eventDates;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.week;

  @override
  void initState() {
    super.initState();

    // Сохраняем только дату без времени
    _eventDates =
        widget.gameDates.map((d) => DateTime(d.year, d.month, d.day)).toSet();

    _selectedDay = _focusedDay;
    FFAppState().choisedDateTrainer = _focusedDay;
  }

  bool _hasEvent(DateTime day) {
    final date = DateTime(day.year, day.month, day.day);
    return _eventDates.contains(date);
  }

  double _getDynamicHeight() {
    switch (_calendarFormat) {
      case CalendarFormat.week:
        return widget.height;
      case CalendarFormat.twoWeeks:
        return widget.height * 2;
      case CalendarFormat.month:
        final firstDayOfMonth =
            DateTime(_focusedDay.year, _focusedDay.month, 1);
        final lastDayOfMonth =
            DateTime(_focusedDay.year, _focusedDay.month + 1, 0);
        final totalWeeks =
            ((lastDayOfMonth.day + firstDayOfMonth.weekday - 1) / 7).ceil();
        return widget.height * totalWeeks;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: widget.width,
      height: _getDynamicHeight(),
      child: TableCalendar(
        locale: 'ru_RU',
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        calendarFormat: _calendarFormat,
        availableCalendarFormats: const {
          CalendarFormat.month: 'Месяц',
          CalendarFormat.week: 'Неделя',
        },
        onFormatChanged: (format) {
          setState(() {
            _calendarFormat = format;
          });
        },
        selectedDayPredicate: (day) => table_utils.isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
          FFAppState().choisedDateTrainer = selectedDay;
        },
        eventLoader: (day) => _hasEvent(day) ? [true] : [],
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            border: Border.all(color: Colors.green, width: 2),
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(8),
          ),
          selectedDecoration: BoxDecoration(
            color: Colors.green,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(8),
          ),
          defaultDecoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(8),
          ),
          weekendDecoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(8),
          ),
          markerDecoration: const BoxDecoration(
            color: Colors.red,
            shape: BoxShape.circle,
          ),
          markersAlignment: Alignment.bottomCenter,
          markersMaxCount: 1,
        ),
        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
        ),
      ),
    );
  }
}

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
