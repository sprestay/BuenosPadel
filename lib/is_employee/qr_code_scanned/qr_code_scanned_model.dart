import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/is_employee/qr_code_scanned/qr_code_scanned_widget.dart';
import 'qr_code_scanned_widget.dart' show QrCodeScannedWidget;
import 'package:flutter/material.dart';

class QrCodeScannedModel extends FlutterFlowModel<QrCodeScannedWidget> {
  ///  Local state fields for this component.

  bool isUsed = false;

  bool isTrainingAbonement = false;

  ///  State fields for stateful widgets in this component.

  Stream<List<PurchasesRow>>? containerSupabaseStream;
  // Stores action output result for [Bottom Sheet - code] action in Container widget.
  String? mechanic;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
