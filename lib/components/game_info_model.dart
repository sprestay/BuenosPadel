import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'game_info_widget.dart' show GameInfoWidget;
import 'package:flutter/material.dart';

class GameInfoModel extends FlutterFlowModel<GameInfoWidget> {
  ///  State fields for stateful widgets in this component.

  Stream<List<GamePlayerRow>>? containerSupabaseStream;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  GameRequestsRow? request;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
