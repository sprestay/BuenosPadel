import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'reg_page_widget.dart' show RegPageWidget;
import 'package:flutter/material.dart';

class RegPageModel extends FlutterFlowModel<RegPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getInitDataFromTelegram] action in regPage widget.
  String? init;
  // Stores action output result for [Backend Call - API (telegramAuth)] action in regPage widget.
  ApiCallResponse? auth;
  // Stores action output result for [Custom Action - customSignInEmailPassword] action in regPage widget.
  String? authSucces;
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
