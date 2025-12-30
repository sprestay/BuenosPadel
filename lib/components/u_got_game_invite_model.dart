import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'u_got_game_invite_widget.dart' show UGotGameInviteWidget;
import 'package:flutter/material.dart';

class UGotGameInviteModel extends FlutterFlowModel<UGotGameInviteWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for avatar component.
  late AvatarModel avatarModel;
  Stream<List<GamePlayerRow>>? containerSupabaseStream;

  @override
  void initState(BuildContext context) {
    avatarModel = createModel(context, () => AvatarModel());
  }

  @override
  void dispose() {
    avatarModel.dispose();
  }
}
