import '../database.dart';

class TrainerBlocksTable extends SupabaseTable<TrainerBlocksRow> {
  @override
  String get tableName => 'trainerBlocks';

  @override
  TrainerBlocksRow createRow(Map<String, dynamic> data) =>
      TrainerBlocksRow(data);
}

class TrainerBlocksRow extends SupabaseDataRow {
  TrainerBlocksRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TrainerBlocksTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  DateTime? get date => getField<DateTime>('date');
  set date(DateTime? value) => setField<DateTime>('date', value);

  PostgresTime? get timeStart => getField<PostgresTime>('timeStart');
  set timeStart(PostgresTime? value) =>
      setField<PostgresTime>('timeStart', value);

  PostgresTime? get timeEnd => getField<PostgresTime>('timeEnd');
  set timeEnd(PostgresTime? value) => setField<PostgresTime>('timeEnd', value);

  String? get reason => getField<String>('reason');
  set reason(String? value) => setField<String>('reason', value);

  int? get trainer => getField<int>('trainer');
  set trainer(int? value) => setField<int>('trainer', value);

  bool? get isAllDay => getField<bool>('isAllDay');
  set isAllDay(bool? value) => setField<bool>('isAllDay', value);
}
