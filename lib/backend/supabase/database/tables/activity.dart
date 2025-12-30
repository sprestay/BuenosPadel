import '../database.dart';

class ActivityTable extends SupabaseTable<ActivityRow> {
  @override
  String get tableName => 'activity';

  @override
  ActivityRow createRow(Map<String, dynamic> data) => ActivityRow(data);
}

class ActivityRow extends SupabaseDataRow {
  ActivityRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ActivityTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get isGame => getField<int>('isGame');
  set isGame(int? value) => setField<int>('isGame', value);

  double? get isTransaction => getField<double>('isTransaction');
  set isTransaction(double? value) => setField<double>('isTransaction', value);

  String? get card => getField<String>('card');
  set card(String? value) => setField<String>('card', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);
}
