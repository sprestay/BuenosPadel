import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'choose_club_widget.dart' show ChooseClubWidget;
import 'package:flutter/material.dart';

class ChooseClubModel extends FlutterFlowModel<ChooseClubWidget> {
  ///  Local state fields for this component.

  bool isMap = false;

  ClubsRow? choisedClub;

  List<ChatsRow> chats = [];
  void addToChats(ChatsRow item) => chats.add(item);
  void removeFromChats(ChatsRow item) => chats.remove(item);
  void removeAtIndexFromChats(int index) => chats.removeAt(index);
  void insertAtIndexInChats(int index, ChatsRow item) =>
      chats.insert(index, item);
  void updateChatsAtIndex(int index, Function(ChatsRow) updateFn) =>
      chats[index] = updateFn(chats[index]);

  ///  State fields for stateful widgets in this component.

  Stream<List<UsersRow>>? containerSupabaseStream;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ChatsRow>? chatsQuary;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ChatUserRow>? chatUser;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ChatUserRow? chatUserCreated;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
