import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'is_trainer_chats_page_widget.dart' show IsTrainerChatsPageWidget;
import 'package:flutter/material.dart';

class IsTrainerChatsPageModel
    extends FlutterFlowModel<IsTrainerChatsPageWidget> {
  ///  Local state fields for this page.

  bool isToday = false;

  bool isTomorrow = false;

  bool isMyLevel = false;

  List<int> readedMessages = [];
  void addToReadedMessages(int item) => readedMessages.add(item);
  void removeFromReadedMessages(int item) => readedMessages.remove(item);
  void removeAtIndexFromReadedMessages(int index) =>
      readedMessages.removeAt(index);
  void insertAtIndexInReadedMessages(int index, int item) =>
      readedMessages.insert(index, item);
  void updateReadedMessagesAtIndex(int index, Function(int) updateFn) =>
      readedMessages[index] = updateFn(readedMessages[index]);

  ///  State fields for stateful widgets in this page.

  Stream<List<UnreadMessagesRow>>? containerSupabaseStream1;
  Stream<List<ChatUserRow>>? containerSupabaseStream2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
