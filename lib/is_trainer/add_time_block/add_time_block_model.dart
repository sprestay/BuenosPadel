import '/flutter_flow/flutter_flow_util.dart';
import 'add_time_block_widget.dart' show AddTimeBlockWidget;
import 'package:flutter/material.dart';

class AddTimeBlockModel extends FlutterFlowModel<AddTimeBlockWidget> {
  ///  Local state fields for this component.

  DateTime? date;

  DateTime? timeStart;

  DateTime? timeEnd;

  String? reason;

  ///  State fields for stateful widgets in this component.

  DateTime? datePicked1;
  // State field(s) for Switch widget.
  bool? switchValue;
  DateTime? datePicked2;
  DateTime? datePicked3;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
