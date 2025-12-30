import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'reg_page_copy_widget.dart' show RegPageCopyWidget;
import 'package:flutter/material.dart';

class RegPageCopyModel extends FlutterFlowModel<RegPageCopyWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // State field(s) for pswrd widget.
  FocusNode? pswrdFocusNode;
  TextEditingController? pswrdTextController;
  late bool pswrdVisibility;
  String? Function(BuildContext, String?)? pswrdTextControllerValidator;

  @override
  void initState(BuildContext context) {
    pswrdVisibility = false;
  }

  @override
  void dispose() {
    emailFocusNode?.dispose();
    emailTextController?.dispose();

    pswrdFocusNode?.dispose();
    pswrdTextController?.dispose();
  }
}
