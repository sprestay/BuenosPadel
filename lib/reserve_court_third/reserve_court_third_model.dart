import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'reserve_court_third_widget.dart' show ReserveCourtThirdWidget;
import 'package:flutter/material.dart';

class ReserveCourtThirdModel extends FlutterFlowModel<ReserveCourtThirdWidget> {
  ///  Local state fields for this page.

  bool isCard = false;

  bool isDeposit = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<CourtReservesRow>? courtIsReserved;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PurchasesRow>? purchases;
  // Stores action output result for [Custom Action - generateUniqueCode] action in Button widget.
  String? code;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  CourtReservesRow? reserve;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
