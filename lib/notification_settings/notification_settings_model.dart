import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'notification_settings_widget.dart' show NotificationSettingsWidget;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';

class NotificationSettingsModel
    extends FlutterFlowModel<NotificationSettingsWidget> {
  ///  Local state fields for this page.

  bool isSaved = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Timer widget.
  final timerInitialTimeMs = 3000;
  int timerMilliseconds = 3000;
  String timerValue = StopWatchTimer.getDisplayTime(
    3000,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // State field(s) for isAll widget.
  bool? isAllValue;
  // State field(s) for isGames widget.
  bool? isGamesValue;
  // State field(s) for isGameUpdates widget.
  bool? isGameUpdatesValue;
  // State field(s) for isInvites widget.
  bool? isInvitesValue;
  // State field(s) for isScore widget.
  bool? isScoreValue;
  // State field(s) for isMessages widget.
  bool? isMessagesValue;
  // State field(s) for isNews widget.
  bool? isNewsValue;
  // State field(s) for isPayments widget.
  bool? isPaymentsValue;
  // State field(s) for isBDiscounts widget.
  bool? isBDiscountsValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    timerController.dispose();
  }
}
