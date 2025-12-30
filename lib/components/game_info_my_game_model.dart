import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import 'game_info_my_game_widget.dart' show GameInfoMyGameWidget;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';

class GameInfoMyGameModel extends FlutterFlowModel<GameInfoMyGameWidget> {
  ///  Local state fields for this component.

  UsersRow? requestedUser;

  bool isAccepted = false;

  bool isDenied = false;

  String? isInvited;

  bool? refresh = false;

  List<int> requested = [];
  void addToRequested(int item) => requested.add(item);
  void removeFromRequested(int item) => requested.remove(item);
  void removeAtIndexFromRequested(int index) => requested.removeAt(index);
  void insertAtIndexInRequested(int index, int item) =>
      requested.insert(index, item);
  void updateRequestedAtIndex(int index, Function(int) updateFn) =>
      requested[index] = updateFn(requested[index]);

  List<int> deletedPlayers = [];
  void addToDeletedPlayers(int item) => deletedPlayers.add(item);
  void removeFromDeletedPlayers(int item) => deletedPlayers.remove(item);
  void removeAtIndexFromDeletedPlayers(int index) =>
      deletedPlayers.removeAt(index);
  void insertAtIndexInDeletedPlayers(int index, int item) =>
      deletedPlayers.insert(index, item);
  void updateDeletedPlayersAtIndex(int index, Function(int) updateFn) =>
      deletedPlayers[index] = updateFn(deletedPlayers[index]);

  ///  State fields for stateful widgets in this component.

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

  Stream<List<GamePlayerRow>>? containerSupabaseStream1;
  Stream<List<GameRequestsRow>>? containerSupabaseStream2;
  // Stores action output result for [Bottom Sheet - profileCard] action in Container widget.
  bool? request;
  // Stores action output result for [Backend Call - API (sendNotification)] action in IconButton widget.
  ApiCallResponse? apiResultlfi;
  // Stores action output result for [Backend Call - API (sendNotification)] action in IconButton widget.
  ApiCallResponse? apiResult7rm;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<RequestAnswerRow>? answers;
  // Stores action output result for [Backend Call - API (sendNotification)] action in IconButton widget.
  ApiCallResponse? apiResultlfihhh;
  // Stores action output result for [Bottom Sheet - invitePlayer] action in Button widget.
  String? nickname;
  // Stores action output result for [Bottom Sheet - cancelGame] action in Container widget.
  bool? cancel;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    timerController.dispose();
  }
}
