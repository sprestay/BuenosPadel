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

import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart' as tc;
import 'package:intl/intl.dart';

class CalendarWithDots extends StatefulWidget {
  const CalendarWithDots({
    super.key,
    this.width,
    this.height, // FlutterFlow может требовать — оставляем
    required this.dotDates,
    this.initialDate,
    this.rowHeight = 44,
    this.dotColor = const Color(0xFFE11D48),
  });

  final double? width;
  final double? height;

  /// Даты, под которыми рисуем точки (время игнорируем)
  final List<DateTime> dotDates;

  final DateTime? initialDate;
  final double rowHeight;
  final Color dotColor;

  @override
  State<CalendarWithDots> createState() => _CalendarWithDotsState();
}

class _CalendarWithDotsState extends State<CalendarWithDots>
    with TickerProviderStateMixin {
  late DateTime _focusedDay;
  DateTime? _selectedDay;

  tc.CalendarFormat _format = tc.CalendarFormat.week;
  PageController? _pageController;

  late Set<int> _dotKeys;

  int _key(DateTime d) => d.year * 10000 + d.month * 100 + d.day;

  DateTime _dayOnly(DateTime d) {
    final x = d.toLocal();
    return DateTime(x.year, x.month, x.day);
  }

  void _buildDotSet() {
    _dotKeys = widget.dotDates.map(_dayOnly).map(_key).toSet();
  }

  bool _hasDot(DateTime day) =>
      _dotKeys.contains(_key(DateTime(day.year, day.month, day.day)));

  String _capFirst(String s) =>
      s.isEmpty ? s : (s[0].toUpperCase() + s.substring(1));

  void _setMonthMode(bool isMonth) {
    final next = isMonth ? tc.CalendarFormat.month : tc.CalendarFormat.week;
    if (_format == next) return;

    setState(() {
      _format = next;
      _focusedDay = _selectedDay ?? _focusedDay;
    });

    // ✅ сохраняем режим в AppState (и триггерим rebuild в FF)
    FFAppState().update(() {
      FFAppState().calendarIsMonthTrainer = isMonth;
    });
  }

  @override
  void initState() {
    super.initState();

    final init = _dayOnly(widget.initialDate ?? getCurrentTimestamp);
    final saved = FFAppState().choisedDateTrainer;
    final start = saved != null ? _dayOnly(saved) : init;

    _focusedDay = start;
    _selectedDay = start;

    _buildDotSet();

    // ✅ стартовый формат берём из AppState
    _format = FFAppState().calendarIsMonthTrainer
        ? tc.CalendarFormat.month
        : tc.CalendarFormat.week;
  }

  @override
  void didUpdateWidget(covariant CalendarWithDots oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dotDates != widget.dotDates) {
      _buildDotSet();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ чтобы виджет реагировал на смену AppState (если ты меняешь bool снаружи)
    context.watch<FFAppState>();

    final theme = FlutterFlowTheme.of(context);
    final locale = FFLocalizations.of(context).languageCode;

    // ✅ если снаружи поменяли режим — синхронизируем
    final desiredFormat = FFAppState().calendarIsMonthTrainer
        ? tc.CalendarFormat.month
        : tc.CalendarFormat.week;
    if (desiredFormat != _format) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _format = desiredFormat;
          _focusedDay = _selectedDay ?? _focusedDay;
        });
      });
    }

    final monthTitle = _capFirst(DateFormat.yMMMM(locale).format(_focusedDay));

    final calendar = tc.TableCalendar<int>(
      headerVisible: false,
      onCalendarCreated: (pc) => _pageController = pc,

      locale: locale,
      firstDay: DateTime.utc(2000, 1, 1),
      lastDay: DateTime.utc(2100, 12, 31),
      focusedDay: _focusedDay,
      calendarFormat: _format,

      sixWeekMonthsEnforced: false,
      startingDayOfWeek: tc.StartingDayOfWeek.monday,
      rowHeight: widget.rowHeight,
      daysOfWeekHeight: 30,

      // горизонтальный свайп — листаем недели/месяцы
      availableGestures: tc.AvailableGestures.horizontalSwipe,

      selectedDayPredicate: (day) => tc.isSameDay(_selectedDay, day),

      onDaySelected: (selectedDay, focusedDay) {
        if (tc.isSameDay(_selectedDay, selectedDay)) return;

        final picked =
            DateTime(selectedDay.year, selectedDay.month, selectedDay.day);

        setState(() {
          _selectedDay = picked;
          _focusedDay = focusedDay;
        });

        // ✅ сохраняем выбранную дату в AppState (и обновляем UI сразу)
        FFAppState().update(() {
          FFAppState().choisedDateTrainer = picked;
        });
      },

      onPageChanged: (focusedDay) {
        setState(() => _focusedDay = focusedDay);
      },

      eventLoader: (day) => _hasDot(day) ? <int>[1] : <int>[],

      daysOfWeekStyle: tc.DaysOfWeekStyle(
        weekdayStyle: theme.bodyLarge.override(
          fontFamily: 'Onest',
          color: const Color(0xFF94969E),
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
        weekendStyle: theme.bodyLarge.override(
          fontFamily: 'Onest',
          color: const Color(0xFF94969E),
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),

      calendarStyle: tc.CalendarStyle(
        defaultTextStyle:
            theme.bodyMedium.override(fontSize: 15, color: theme.primaryText),
        weekendTextStyle:
            theme.bodyMedium.override(fontSize: 15, color: theme.primaryText),
        outsideTextStyle: theme.labelMedium.override(fontSize: 15),

        selectedTextStyle: theme.titleSmall.override(
          fontFamily: 'Onest',
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),

        // ✅ сегодня — цифра чёрная
        todayTextStyle: theme.bodyMedium.override(
          fontSize: 15,
          color: theme.primaryText,
          fontWeight: FontWeight.w600,
        ),

        cellMargin: const EdgeInsets.all(2),

        defaultDecoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE3E4E8), width: 1),
        ),
        weekendDecoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE3E4E8), width: 1),
        ),
        outsideDecoration: BoxDecoration(
          color: const Color(0xFFF5F6F8),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE3E4E8), width: 1),
        ),
        selectedDecoration: BoxDecoration(
          color: theme.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        todayDecoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: theme.primary, width: 2),
        ),
      ),

      calendarBuilders: tc.CalendarBuilders<int>(
        markerBuilder: (context, day, events) {
          if (events.isEmpty) return null;
          return Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: widget.dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          );
        },
      ),
    );

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ✅ header: месяц слева, 2 стрелки справа рядом
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 8, 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  monthTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.titleLarge.override(
                    fontFamily: 'Onest',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    splashRadius: 18,
                    icon: Icon(Icons.chevron_left, color: theme.primaryText),
                    onPressed: () => _pageController?.previousPage(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    splashRadius: 18,
                    icon: Icon(Icons.chevron_right, color: theme.primaryText),
                    onPressed: () => _pageController?.nextPage(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // ✅ свайп вниз/вверх по календарю: неделя <-> месяц
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onVerticalDragEnd: (details) {
            final v = details.primaryVelocity ?? 0;
            if (v == 0) return;

            if (v > 0) {
              // вниз -> месяц
              _setMonthMode(true);
            } else {
              // вверх -> неделя
              _setMonthMode(false);
            }
          },
          child: AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: calendar,
          ),
        ),
      ],
    );

    return SizedBox(
      width: widget.width,
      height: widget.height, // ты задаёшь условием снаружи по bool
      child: content,
    );
  }
}

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
