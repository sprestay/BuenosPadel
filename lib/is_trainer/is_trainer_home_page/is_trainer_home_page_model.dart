import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'is_trainer_home_page_widget.dart' show IsTrainerHomePageWidget;
import 'package:flutter/material.dart';

class IsTrainerHomePageModel extends FlutterFlowModel<IsTrainerHomePageWidget> {
  ///  Local state fields for this page.

  DateTime? selectedDate;

  bool isMonthCalendar = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {}
}
