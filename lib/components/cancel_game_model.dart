import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cancel_game_widget.dart' show CancelGameWidget;
import 'package:flutter/material.dart';

class CancelGameModel extends FlutterFlowModel<CancelGameWidget> {
  ///  Local state fields for this component.

  List<GamePlayerRow> gamePlayers = [];
  void addToGamePlayers(GamePlayerRow item) => gamePlayers.add(item);
  void removeFromGamePlayers(GamePlayerRow item) => gamePlayers.remove(item);
  void removeAtIndexFromGamePlayers(int index) => gamePlayers.removeAt(index);
  void insertAtIndexInGamePlayers(int index, GamePlayerRow item) =>
      gamePlayers.insert(index, item);
  void updateGamePlayersAtIndex(int index, Function(GamePlayerRow) updateFn) =>
      gamePlayers[index] = updateFn(gamePlayers[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Query Rows] action in cancelGame widget.
  List<UsersRow>? user;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<UsersRow>? player;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
