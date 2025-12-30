import '../database.dart';

class GoodsTable extends SupabaseTable<GoodsRow> {
  @override
  String get tableName => 'goods';

  @override
  GoodsRow createRow(Map<String, dynamic> data) => GoodsRow(data);
}

class GoodsRow extends SupabaseDataRow {
  GoodsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GoodsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get isMerch => getField<int>('isMerch');
  set isMerch(int? value) => setField<int>('isMerch', value);

  int? get isInventory => getField<int>('isInventory');
  set isInventory(int? value) => setField<int>('isInventory', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  int? get admin => getField<int>('admin');
  set admin(int? value) => setField<int>('admin', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get isAbonement => getField<int>('isAbonement');
  set isAbonement(int? value) => setField<int>('isAbonement', value);

  String? get clubName => getField<String>('clubName');
  set clubName(String? value) => setField<String>('clubName', value);
}
