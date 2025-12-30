import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'tournament_info_widget.dart' show TournamentInfoWidget;
import 'package:flutter/material.dart';

class TournamentInfoModel extends FlutterFlowModel<TournamentInfoWidget> {
  ///  Local state fields for this component.

  bool isPlayers = false;

  bool isRequested = false;

  ///  State fields for stateful widgets in this component.

  Stream<List<TournamentRequestsRow>>? containerSupabaseStream;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
