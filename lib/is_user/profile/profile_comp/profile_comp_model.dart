import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'profile_comp_widget.dart' show ProfileCompWidget;
import 'package:flutter/material.dart';

class ProfileCompModel extends FlutterFlowModel<ProfileCompWidget> {
  ///  Local state fields for this page.

  String? image;

  String? name;

  bool? uploading = false;

  String? hand;

  String? position;

  bool isSaved = false;

  ///  State fields for stateful widgets in this page.

  Stream<List<UsersRow>>? profileCompSupabaseStream;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();
  }
}
