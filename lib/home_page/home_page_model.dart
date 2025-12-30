import '/backend/supabase/supabase.dart';
import '/components/game_widget.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  List<int> leavedGames = [];
  void addToLeavedGames(int item) => leavedGames.add(item);
  void removeFromLeavedGames(int item) => leavedGames.remove(item);
  void removeAtIndexFromLeavedGames(int index) => leavedGames.removeAt(index);
  void insertAtIndexInLeavedGames(int index, int item) =>
      leavedGames.insert(index, item);
  void updateLeavedGamesAtIndex(int index, Function(int) updateFn) =>
      leavedGames[index] = updateFn(leavedGames[index]);

  bool isCanceled = false;

  bool isQuit = false;

  bool isComment = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in homePage widget.
  List<UsersRow>? user;
  // Stores action output result for [Backend Call - Query Rows] action in homePage widget.
  List<GamesRow>? gameParameter;
  // Stores action output result for [Backend Call - Query Rows] action in homePage widget.
  List<GamePlayerRow>? playersgame;
  // Stores action output result for [Bottom Sheet - gameInfoMyGame] action in homePage widget.
  String? myGameHome;
  // Stores action output result for [Bottom Sheet - gameInfoJoined] action in homePage widget.
  String? gameJoinedHome;
  // Stores action output result for [Backend Call - Query Rows] action in homePage widget.
  List<GamePlayerRow>? comments;
  // Stores action output result for [Backend Call - Query Rows] action in homePage widget.
  List<GamesRow>? game;
  // Stores action output result for [Bottom Sheet - comment] action in homePage widget.
  bool? comment;
  // Stores action output result for [Backend Call - Query Rows] action in homePage widget.
  List<GameCanceledRow>? canceledGames;
  // Stores action output result for [Backend Call - Query Rows] action in homePage widget.
  List<RequestAnswerRow>? requests;
  // Stores action output result for [Backend Call - Query Rows] action in homePage widget.
  List<GameInvitesRow>? invites;
  Stream<List<UsersRow>>? containerSupabaseStream1;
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

  Completer<List<ClubsRow>>? requestCompleter;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Stores action output result for [Backend Call - Query Rows] action in Image widget.
  List<TournamentsRow>? tournament;
  // Stores action output result for [Backend Call - Query Rows] action in Image widget.
  List<TournamentPlayersRow>? players;
  // Stores action output result for [Backend Call - Query Rows] action in Image widget.
  List<UsersRow>? trainer;
  // Stores action output result for [Backend Call - Query Rows] action in Image widget.
  List<GoodsRow>? good;
  // Stores action output result for [Backend Call - Query Rows] action in Image widget.
  List<MerchRow>? merch;
  // Stores action output result for [Backend Call - Query Rows] action in Image widget.
  List<InventoryRow>? inventory;
  // Stores action output result for [Backend Call - Query Rows] action in Image widget.
  List<AbonementRow>? abonement;
  Stream<List<GamePlayerRow>>? containerSupabaseStream2;
  Stream<List<GamesRow>>? containerSupabaseStream3;
  // Models for game dynamic component.
  late FlutterFlowDynamicModels<GameModel> gameModels;
  // Stores action output result for [Bottom Sheet - gameInfoMyGame] action in game widget.
  String? myGame;
  // Stores action output result for [Bottom Sheet - gameInfoJoined] action in game widget.
  String? gameJoined;
  Stream<List<CourtReservesRow>>? containerSupabaseStream4;

  @override
  void initState(BuildContext context) {
    gameModels = FlutterFlowDynamicModels(() => GameModel());
  }

  @override
  void dispose() {
    timerController.dispose();
    gameModels.dispose();
  }

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
