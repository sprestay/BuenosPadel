import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'game_info_coach_widget.dart' show GameInfoCoachWidget;
import 'package:flutter/material.dart';

class GameInfoCoachModel extends FlutterFlowModel<GameInfoCoachWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for avatar component.
  late AvatarModel avatarModel;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<UsersRow>? me1;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ChatsRow>? chat1New;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ChatsRow>? chat2New;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ChatsRow? chat3New;
  // Stores action output result for [Bottom Sheet - cancelGameCoach] action in Container widget.
  bool? cancel;

  @override
  void initState(BuildContext context) {
    avatarModel = createModel(context, () => AvatarModel());
  }

  @override
  void dispose() {
    avatarModel.dispose();
  }
}
