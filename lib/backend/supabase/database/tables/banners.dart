import '../database.dart';

class BannersTable extends SupabaseTable<BannersRow> {
  @override
  String get tableName => 'banners';

  @override
  BannersRow createRow(Map<String, dynamic> data) => BannersRow(data);
}

class BannersRow extends SupabaseDataRow {
  BannersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BannersTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  int? get isTournament => getField<int>('isTournament');
  set isTournament(int? value) => setField<int>('isTournament', value);

  int? get isTrainer => getField<int>('isTrainer');
  set isTrainer(int? value) => setField<int>('isTrainer', value);

  int? get admin => getField<int>('admin');
  set admin(int? value) => setField<int>('admin', value);

  int? get views => getField<int>('views');
  set views(int? value) => setField<int>('views', value);

  String? get link => getField<String>('link');
  set link(String? value) => setField<String>('link', value);

  bool? get isShow => getField<bool>('isShow');
  set isShow(bool? value) => setField<bool>('isShow', value);

  bool? get isDone => getField<bool>('isDone');
  set isDone(bool? value) => setField<bool>('isDone', value);

  String? get type => getField<String>('type');
  set type(String? value) => setField<String>('type', value);

  int? get isGoods => getField<int>('isGoods');
  set isGoods(int? value) => setField<int>('isGoods', value);
}
