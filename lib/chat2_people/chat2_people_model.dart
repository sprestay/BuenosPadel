import '/backend/supabase/supabase.dart';
import '/components/avatar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import 'chat2_people_widget.dart' show Chat2PeopleWidget;
import 'package:flutter/material.dart';

class Chat2PeopleModel extends FlutterFlowModel<Chat2PeopleWidget> {
  ///  Local state fields for this page.

  bool isMenu = false;

  String? image;

  bool isPressed = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in chat2People widget.
  List<UnreadMessagesRow>? unreadeMessages1;
  Stream<List<MessagesRow>>? containerSupabaseStream1;
  Stream<List<ChatUserRow>>? containerSupabaseStream2;
  Stream<List<BlockedUsersRow>>? containerSupabaseStream3;
  // Model for avatar component.
  late AvatarModel avatarModel;
  Stream<List<BlockedUsersRow>>? containerSupabaseStream4;
  bool isDataUploading_uploadDataWg100000 = false;
  FFUploadedFile uploadedLocalFile_uploadDataWg100000 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataWg100000 = '';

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
  void initState(BuildContext context) {
    avatarModel = createModel(context, () => AvatarModel());
  }

  @override
  void dispose() {
    avatarModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
