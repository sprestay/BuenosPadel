import '/backend/supabase/supabase.dart';
import '/components/game_widget.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'my_games_widget.dart' show MyGamesWidget;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';

class MyGamesModel extends FlutterFlowModel<MyGamesWidget> {
  ///  Local state fields for this page.

  bool isComing = false;

  bool isMine = false;

  bool isQuit = false;

  bool isCanceled = false;

  bool? refresh = false;

  List<int> quitGames = [];
  void addToQuitGames(int item) => quitGames.add(item);
  void removeFromQuitGames(int item) => quitGames.remove(item);
  void removeAtIndexFromQuitGames(int index) => quitGames.removeAt(index);
  void insertAtIndexInQuitGames(int index, int item) =>
      quitGames.insert(index, item);
  void updateQuitGamesAtIndex(int index, Function(int) updateFn) =>
      quitGames[index] = updateFn(quitGames[index]);

  List<GamesRow> gamesNotEndedState = [];
  void addToGamesNotEndedState(GamesRow item) => gamesNotEndedState.add(item);
  void removeFromGamesNotEndedState(GamesRow item) =>
      gamesNotEndedState.remove(item);
  void removeAtIndexFromGamesNotEndedState(int index) =>
      gamesNotEndedState.removeAt(index);
  void insertAtIndexInGamesNotEndedState(int index, GamesRow item) =>
      gamesNotEndedState.insert(index, item);
  void updateGamesNotEndedStateAtIndex(
          int index, Function(GamesRow) updateFn) =>
      gamesNotEndedState[index] = updateFn(gamesNotEndedState[index]);

  List<int> gamesToCancel = [];
  void addToGamesToCancel(int item) => gamesToCancel.add(item);
  void removeFromGamesToCancel(int item) => gamesToCancel.remove(item);
  void removeAtIndexFromGamesToCancel(int index) =>
      gamesToCancel.removeAt(index);
  void insertAtIndexInGamesToCancel(int index, int item) =>
      gamesToCancel.insert(index, item);
  void updateGamesToCancelAtIndex(int index, Function(int) updateFn) =>
      gamesToCancel[index] = updateFn(gamesToCancel[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in myGames widget.
  List<UsersRow>? user;
  // Stores action output result for [Backend Call - Query Rows] action in myGames widget.
  List<GamePlayerRow>? gamesNotEnded;
  // Stores action output result for [Backend Call - Query Rows] action in myGames widget.
  List<GamesRow>? gamesNotEndedQuery;
  // Stores action output result for [Backend Call - Query Rows] action in myGames widget.
  List<GamePlayerRow>? playersCountCancel;
  // Stores action output result for [Backend Call - Query Rows] action in myGames widget.
  List<GameCanceledRow>? canceledGames;
  // Stores action output result for [Backend Call - Query Rows] action in myGames widget.
  List<RequestAnswerRow>? requests;
  // Stores action output result for [Backend Call - Query Rows] action in myGames widget.
  List<GameInvitesRow>? invites;
  Stream<List<UsersRow>>? stackSupabaseStream;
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
  Stream<List<GamesRow>>? containerSupabaseStream2;
  // Models for game dynamic component.
  late FlutterFlowDynamicModels<GameModel> gameModels;
  // Stores action output result for [Bottom Sheet - gameInfoMyGame] action in game widget.
  String? gameInfoMyGame;
  // Stores action output result for [Bottom Sheet - gameInfoJoined] action in game widget.
  String? gameJoined;

  @override
  void initState(BuildContext context) {
    gameModels = FlutterFlowDynamicModels(() => GameModel());
  }

  @override
  void dispose() {
    timerController.dispose();
    gameModels.dispose();
  }
}
