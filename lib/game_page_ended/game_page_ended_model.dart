import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'game_page_ended_widget.dart' show GamePageEndedWidget;
import 'package:flutter/material.dart';

class GamePageEndedModel extends FlutterFlowModel<GamePageEndedWidget> {
  ///  Local state fields for this page.

  List<GamePlayerRow> gamePlayers = [];
  void addToGamePlayers(GamePlayerRow item) => gamePlayers.add(item);
  void removeFromGamePlayers(GamePlayerRow item) => gamePlayers.remove(item);
  void removeAtIndexFromGamePlayers(int index) => gamePlayers.removeAt(index);
  void insertAtIndexInGamePlayers(int index, GamePlayerRow item) =>
      gamePlayers.insert(index, item);
  void updateGamePlayersAtIndex(int index, Function(GamePlayerRow) updateFn) =>
      gamePlayers[index] = updateFn(gamePlayers[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in gamePageEnded widget.
  List<GamePlayerRow>? players;
  Stream<List<GamePlayerRow>>? containerSupabaseStream;
  // Model for avatar component.
  late AvatarModel avatarModel1;
  // Model for avatar component.
  late AvatarModel avatarModel2;
  // Model for avatar component.
  late AvatarModel avatarModel3;
  // Model for avatar component.
  late AvatarModel avatarModel4;

  @override
  void initState(BuildContext context) {
    avatarModel1 = createModel(context, () => AvatarModel());
    avatarModel2 = createModel(context, () => AvatarModel());
    avatarModel3 = createModel(context, () => AvatarModel());
    avatarModel4 = createModel(context, () => AvatarModel());
  }

  @override
  void dispose() {
    avatarModel1.dispose();
    avatarModel2.dispose();
    avatarModel3.dispose();
    avatarModel4.dispose();
  }
}
