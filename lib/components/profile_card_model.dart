import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'profile_card_widget.dart' show ProfileCardWidget;
import 'package:flutter/material.dart';

class ProfileCardModel extends FlutterFlowModel<ProfileCardWidget> {
  ///  Local state fields for this component.

  bool isComments = false;

  ///  State fields for stateful widgets in this component.

  // Model for avatar component.
  late AvatarModel avatarModel;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UsersRow>? me1;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<ChatsRow>? chat1New;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<ChatsRow>? chat2New;
  // Stores action output result for [Backend Call - Insert Row] action in Container widget.
  ChatsRow? chat3New;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<UsersRow>? me;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ChatsRow>? chat1;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ChatsRow>? chat2;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ChatsRow? chat3;

  @override
  void initState(BuildContext context) {
    avatarModel = createModel(context, () => AvatarModel());
  }

  @override
  void dispose() {
    avatarModel.dispose();
  }
}
