import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'create_game_first_widget.dart' show CreateGameFirstWidget;
import 'package:flutter/material.dart';

class CreateGameFirstModel extends FlutterFlowModel<CreateGameFirstWidget> {
  ///  Local state fields for this page.

  DateTime? dateTime;

  CourtRow? court;

  DateTime? day;

  ///  State fields for stateful widgets in this page.

  Stream<List<CourtRow>>? containerSupabaseStream;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
