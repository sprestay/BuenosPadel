import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_support_widget.dart' show ChatSupportWidget;
import 'package:flutter/material.dart';

class ChatSupportModel extends FlutterFlowModel<ChatSupportWidget> {
  ///  Local state fields for this page.

  bool isMenu = false;

  String? image;

  bool isPressed = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in chatSupport widget.
  List<UnreadMessagesRow>? unreadeMessages1;
  Stream<List<MessagesRow>>? containerSupabaseStream1;
  Stream<List<ChatUserRow>>? containerSupabaseStream2;
  bool isDataUploading_uploadDataWg100000oo = false;
  FFUploadedFile uploadedLocalFile_uploadDataWg100000oo =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataWg100000oo = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - Insert Row] action in TextField widget.
  MessagesRow? message;
  // Stores action output result for [Backend Call - Insert Row] action in Icon widget.
  MessagesRow? message1;
  // Stores action output result for [Backend Call - Insert Row] action in Icon widget.
  MessagesRow? message2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
