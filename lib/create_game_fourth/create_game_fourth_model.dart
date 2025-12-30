import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'create_game_fourth_widget.dart' show CreateGameFourthWidget;
import 'package:flutter/material.dart';

class CreateGameFourthModel extends FlutterFlowModel<CreateGameFourthWidget> {
  ///  Local state fields for this page.

  bool eee = false;

  bool isCard = false;

  bool isDeposit = false;

  bool isAbonement = false;

  bool isPressed = false;

  ///  State fields for stateful widgets in this page.

  Stream<List<UsersRow>>? containerSupabaseStream;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<GamesRow>? gameExist;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PurchasesRow>? purchases;
  // Stores action output result for [Custom Action - generateUniqueCode] action in Button widget.
  String? code;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  GamesRow? game;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ChatsRow? chat;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
