import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'is_trainer_profile_page_widget.dart' show IsTrainerProfilePageWidget;
import 'package:flutter/material.dart';

class IsTrainerProfilePageModel
    extends FlutterFlowModel<IsTrainerProfilePageWidget> {
  ///  Local state fields for this page.

  DateTime? isMondayStart;

  DateTime? isMondayEnd;

  DateTime? isTuesdayStart;

  DateTime? isTuesdayEnd;

  DateTime? isWednesdayStart;

  DateTime? isWednesdayEnd;

  DateTime? isThurdayStart;

  DateTime? isThursdayEnd;

  DateTime? isFridayStart;

  DateTime? isFridayEnd;

  DateTime? isSaturdayStart;

  DateTime? isSaturdayEnd;

  DateTime? isSundayStart;

  DateTime? isSundayEnd;

  List<int> deletedBlocks = [];
  void addToDeletedBlocks(int item) => deletedBlocks.add(item);
  void removeFromDeletedBlocks(int item) => deletedBlocks.remove(item);
  void removeAtIndexFromDeletedBlocks(int index) =>
      deletedBlocks.removeAt(index);
  void insertAtIndexInDeletedBlocks(int index, int item) =>
      deletedBlocks.insert(index, item);
  void updateDeletedBlocksAtIndex(int index, Function(int) updateFn) =>
      deletedBlocks[index] = updateFn(deletedBlocks[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in isTrainerProfilePage widget.
  List<UsersRow>? user;
  Stream<List<UsersRow>>? containerSupabaseStream1;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for isMonday widget.
  bool? isMondayValue;
  DateTime? datePicked3;
  DateTime? datePicked4;
  // State field(s) for isTuesday widget.
  bool? isTuesdayValue;
  DateTime? datePicked5;
  DateTime? datePicked6;
  // State field(s) for isWednesday widget.
  bool? isWednesdayValue;
  DateTime? datePicked7;
  DateTime? datePicked8;
  // State field(s) for isThursday widget.
  bool? isThursdayValue;
  DateTime? datePicked9;
  DateTime? datePicked10;
  // State field(s) for isFriday widget.
  bool? isFridayValue;
  DateTime? datePicked11;
  DateTime? datePicked12;
  // State field(s) for isSaturday widget.
  bool? isSaturdayValue;
  DateTime? datePicked13;
  DateTime? datePicked14;
  // State field(s) for isSunday widget.
  bool? isSundayValue;
  Stream<List<TrainerBlocksRow>>? containerSupabaseStream2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
