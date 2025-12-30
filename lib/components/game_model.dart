import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'game_widget.dart' show GameWidget;
import 'package:flutter/material.dart';

class GameModel extends FlutterFlowModel<GameWidget> {
  ///  State fields for stateful widgets in this component.

  Stream<List<GamePlayerRow>>? containerSupabaseStream1;
  Stream<List<GameRequestsRow>>? containerSupabaseStream2;
  Stream<List<GamePlayerRow>>? rowSupabaseStream;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PurchasesRow>? purchase;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
