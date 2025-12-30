import '../database.dart';

class MerchTable extends SupabaseTable<MerchRow> {
  @override
  String get tableName => 'merch';

  @override
  MerchRow createRow(Map<String, dynamic> data) => MerchRow(data);
}

class MerchRow extends SupabaseDataRow {
  MerchRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MerchTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  String? get desk => getField<String>('desk');
  set desk(String? value) => setField<String>('desk', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  int? get quantity => getField<int>('quantity');
  set quantity(int? value) => setField<int>('quantity', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);
}
