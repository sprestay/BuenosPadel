import '../database.dart';

class CourtTable extends SupabaseTable<CourtRow> {
  @override
  String get tableName => 'court';

  @override
  CourtRow createRow(Map<String, dynamic> data) => CourtRow(data);
}

class CourtRow extends SupabaseDataRow {
  CourtRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CourtTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get number => getField<int>('number');
  set number(int? value) => setField<int>('number', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  String? get schedule => getField<String>('schedule');
  set schedule(String? value) => setField<String>('schedule', value);
}
