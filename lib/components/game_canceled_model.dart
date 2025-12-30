import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'game_canceled_widget.dart' show GameCanceledWidget;
import 'package:flutter/material.dart';

class GameCanceledModel extends FlutterFlowModel<GameCanceledWidget> {
  ///  State fields for stateful widgets in this component.

  Stream<List<GamesRow>>? containerSupabaseStream;
  // Model for avatar component.
  late AvatarModel avatarModel;

  @override
  void initState(BuildContext context) {
    avatarModel = createModel(context, () => AvatarModel());
  }

  @override
  void dispose() {
    avatarModel.dispose();
  }
}
