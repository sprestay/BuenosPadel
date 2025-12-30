import '/backend/supabase/supabase.dart';
import '/components/game_find_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'find_game_widget.dart' show FindGameWidget;
import 'package:flutter/material.dart';

class FindGameModel extends FlutterFlowModel<FindGameWidget> {
  ///  Local state fields for this page.

  bool isToday = false;

  bool isTomorrow = false;

  bool isMyLevel = false;

  ///  State fields for stateful widgets in this page.

  Stream<List<GamePlayerRow>>? containerSupabaseStream1;
  Stream<List<GamesRow>>? containerSupabaseStream2;
  // Models for gameFind dynamic component.
  late FlutterFlowDynamicModels<GameFindModel> gameFindModels;

  @override
  void initState(BuildContext context) {
    gameFindModels = FlutterFlowDynamicModels(() => GameFindModel());
  }

  @override
  void dispose() {
    gameFindModels.dispose();
  }
}
