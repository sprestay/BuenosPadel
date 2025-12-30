import '../database.dart';

class CourtReservesTable extends SupabaseTable<CourtReservesRow> {
  @override
  String get tableName => 'courtReserves';

  @override
  CourtReservesRow createRow(Map<String, dynamic> data) =>
      CourtReservesRow(data);
}

class CourtReservesRow extends SupabaseDataRow {
  CourtReservesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CourtReservesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  DateTime? get date => getField<DateTime>('date');
  set date(DateTime? value) => setField<DateTime>('date', value);

  PostgresTime? get timeStart => getField<PostgresTime>('timeStart');
  set timeStart(PostgresTime? value) =>
      setField<PostgresTime>('timeStart', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  bool? get isEnded => getField<bool>('isEnded');
  set isEnded(bool? value) => setField<bool>('isEnded', value);

  int? get durationInMinutes => getField<int>('durationInMinutes');
  set durationInMinutes(int? value) =>
      setField<int>('durationInMinutes', value);

  String? get code => getField<String>('code');
  set code(String? value) => setField<String>('code', value);

  int? get court => getField<int>('court');
  set court(int? value) => setField<int>('court', value);

  int? get courtNumber => getField<int>('courtNumber');
  set courtNumber(int? value) => setField<int>('courtNumber', value);

  PostgresTime? get timeEnd => getField<PostgresTime>('timeEnd');
  set timeEnd(PostgresTime? value) => setField<PostgresTime>('timeEnd', value);

  bool? get isCanceled => getField<bool>('isCanceled');
  set isCanceled(bool? value) => setField<bool>('isCanceled', value);
}
