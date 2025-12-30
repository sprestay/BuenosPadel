import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'inventory_widget.dart' show InventoryWidget;
import 'package:flutter/material.dart';

class InventoryModel extends FlutterFlowModel<InventoryWidget> {
  ///  Local state fields for this component.

  String? time = '1';

  bool isCard = false;

  DateTime? date;

  String? selectedTime = '';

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
