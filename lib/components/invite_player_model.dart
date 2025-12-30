import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'invite_player_widget.dart' show InvitePlayerWidget;
import 'package:flutter/material.dart';

class InvitePlayerModel extends FlutterFlowModel<InvitePlayerWidget> {
  ///  Local state fields for this component.

  bool isNoUser = false;

  bool isAlreadySet = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<UsersRow>? user;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<GameInvitesRow>? invite;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
