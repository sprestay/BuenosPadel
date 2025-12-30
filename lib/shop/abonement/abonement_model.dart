import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'abonement_widget.dart' show AbonementWidget;
import 'package:flutter/material.dart';

class AbonementModel extends FlutterFlowModel<AbonementWidget> {
  ///  Local state fields for this component.

  String? time;

  bool isCard = false;

  bool isDeposit = false;

  ///  State fields for stateful widgets in this component.

  Stream<List<UsersRow>>? containerSupabaseStream;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for Slider widget.
  double? sliderValue;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PurchasesRow>? purchases;
  // Stores action output result for [Custom Action - generateUniqueCode] action in Button widget.
  String? code;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
