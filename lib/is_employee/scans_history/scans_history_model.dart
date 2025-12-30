import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'scans_history_widget.dart' show ScansHistoryWidget;
import 'package:flutter/material.dart';

class ScansHistoryModel extends FlutterFlowModel<ScansHistoryWidget> {
  ///  Local state fields for this page.

  String? period = 'Сегодня';

  String? type;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
