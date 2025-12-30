import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'employee_profile_page_widget.dart' show EmployeeProfilePageWidget;
import 'package:flutter/material.dart';

class EmployeeProfilePageModel
    extends FlutterFlowModel<EmployeeProfilePageWidget> {
  ///  Local state fields for this page.

  String? deposit;

  ///  State fields for stateful widgets in this page.

  Stream<List<UsersRow>>? containerSupabaseStream;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
