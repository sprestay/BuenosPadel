import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'trainer_widget.dart' show TrainerWidget;
import 'package:flutter/material.dart';

class TrainerModel extends FlutterFlowModel<TrainerWidget> {
  ///  Local state fields for this component.

  bool isCard = false;

  DateTime? date;

  String? selectedTime = '';

  bool isDeposit = false;

  bool isComments = false;

  ///  State fields for stateful widgets in this component.

  Stream<List<UsersRow>>? containerSupabaseStream;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UsersRow>? me1;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<ChatsRow>? chat1New;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<ChatsRow>? chat2New;
  // Stores action output result for [Backend Call - Insert Row] action in Container widget.
  ChatsRow? chat3New;
  // State field(s) for Slider widget.
  double? sliderValue;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PurchasesRow>? purchases;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<CourtRow>? courts;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<GamesRow>? games;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<CourtReservesRow>? reserves;
  // Stores action output result for [Custom Action - generateUniqueCode] action in Button widget.
  String? code;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  GamesRow? game;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
