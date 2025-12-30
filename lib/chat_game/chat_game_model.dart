import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'chat_game_widget.dart' show ChatGameWidget;
import 'package:flutter/material.dart';

class ChatGameModel extends FlutterFlowModel<ChatGameWidget> {
  ///  Local state fields for this page.

  bool isMenu = false;

  String? image;

  List<int> users = [];
  void addToUsers(int item) => users.add(item);
  void removeFromUsers(int item) => users.remove(item);
  void removeAtIndexFromUsers(int index) => users.removeAt(index);
  void insertAtIndexInUsers(int index, int item) => users.insert(index, item);
  void updateUsersAtIndex(int index, Function(int) updateFn) =>
      users[index] = updateFn(users[index]);

  bool isPressed = false;

  ///  State fields for stateful widgets in this page.

  Stream<List<MessagesRow>>? containerSupabaseStream1;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UnreadMessagesRow>? unreadMessages;
  Stream<List<ChatUserRow>>? containerSupabaseStream2;
  bool isDataUploading_uploadDataWg100 = false;
  FFUploadedFile uploadedLocalFile_uploadDataWg100 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataWg100 = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - Insert Row] action in TextField widget.
  MessagesRow? message;
  // Stores action output result for [Backend Call - Insert Row] action in Icon widget.
  MessagesRow? message1;
  // Stores action output result for [Bottom Sheet - gameInfoMyGame] action in Row widget.
  String? gameInfoMyGame;
  // Stores action output result for [Bottom Sheet - gameInfoJoined] action in Row widget.
  String? gameJoined;
  // Stores action output result for [Bottom Sheet - quitGame] action in Row widget.
  bool? quit;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
