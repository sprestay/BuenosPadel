import '../database.dart';

class AbonementTable extends SupabaseTable<AbonementRow> {
  @override
  String get tableName => 'abonement';

  @override
  AbonementRow createRow(Map<String, dynamic> data) => AbonementRow(data);
}

class AbonementRow extends SupabaseDataRow {
  AbonementRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AbonementTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  int? get courtRentQuantity => getField<int>('courtRentQuantity');
  set courtRentQuantity(int? value) =>
      setField<int>('courtRentQuantity', value);

  int? get trainingsQuantity => getField<int>('trainingsQuantity');
  set trainingsQuantity(int? value) =>
      setField<int>('trainingsQuantity', value);

  String? get desk => getField<String>('desk');
  set desk(String? value) => setField<String>('desk', value);

  int? get periodMonths => getField<int>('periodMonths');
  set periodMonths(int? value) => setField<int>('periodMonths', value);

  String? get colour => getField<String>('colour');
  set colour(String? value) => setField<String>('colour', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);
}
