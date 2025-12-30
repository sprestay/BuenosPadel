import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_page_copy_widget.dart' show ProfilePageCopyWidget;
import 'package:flutter/material.dart';

class ProfilePageCopyModel extends FlutterFlowModel<ProfilePageCopyWidget> {
  ///  Local state fields for this page.

  String? deposit;

  bool isCopied = false;

  ///  State fields for stateful widgets in this page.

  Stream<List<UsersRow>>? containerSupabaseStream;
  // Stores action output result for [Bottom Sheet - deposit] action in Row widget.
  String? depositOpened;
  // Stores action output result for [Bottom Sheet - deposit] action in Button widget.
  String? depositOpenedCopy;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
