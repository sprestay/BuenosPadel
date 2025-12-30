import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'start_page_widget.dart' show StartPageWidget;
import 'package:flutter/material.dart';

class StartPageModel extends FlutterFlowModel<StartPageWidget> {
  ///  Local state fields for this page.

  List<ChatsRow> chats = [];
  void addToChats(ChatsRow item) => chats.add(item);
  void removeFromChats(ChatsRow item) => chats.remove(item);
  void removeAtIndexFromChats(int index) => chats.removeAt(index);
  void insertAtIndexInChats(int index, ChatsRow item) =>
      chats.insert(index, item);
  void updateChatsAtIndex(int index, Function(ChatsRow) updateFn) =>
      chats[index] = updateFn(chats[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in startPage widget.
  List<UsersRow>? user;
  // Stores action output result for [Backend Call - Query Rows] action in startPage widget.
  List<ChatsRow>? chatsQuary;
  // Stores action output result for [Backend Call - Query Rows] action in startPage widget.
  List<ChatUserRow>? chatUser;
  // Stores action output result for [Backend Call - Insert Row] action in startPage widget.
  ChatUserRow? chatUserCreated;
  // Stores action output result for [Backend Call - Query Rows] action in startPage widget.
  List<ChatUserRow>? supportChat;
  // Stores action output result for [Backend Call - Insert Row] action in startPage widget.
  ChatsRow? chat;
  // Stores action output result for [Backend Call - Query Rows] action in startPage widget.
  List<EmployeesRow>? employee;
  // Stores action output result for [Custom Action - getTelegramStartParam] action in startPage widget.
  String? parameter;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
