import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'game_info_joined_widget.dart' show GameInfoJoinedWidget;
import 'package:flutter/material.dart';

class GameInfoJoinedModel extends FlutterFlowModel<GameInfoJoinedWidget> {
  ///  State fields for stateful widgets in this component.

  Stream<List<GamePlayerRow>>? containerSupabaseStream;
  // Stores action output result for [Bottom Sheet - quitGame] action in Container widget.
  bool? quit;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
