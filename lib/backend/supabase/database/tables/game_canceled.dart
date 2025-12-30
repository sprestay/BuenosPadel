import '../database.dart';

class GameCanceledTable extends SupabaseTable<GameCanceledRow> {
  @override
  String get tableName => 'gameCanceled';

  @override
  GameCanceledRow createRow(Map<String, dynamic> data) => GameCanceledRow(data);
}

class GameCanceledRow extends SupabaseDataRow {
  GameCanceledRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GameCanceledTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  int? get game => getField<int>('game');
  set game(int? value) => setField<int>('game', value);

  bool? get isReaded => getField<bool>('isReaded');
  set isReaded(bool? value) => setField<bool>('isReaded', value);
}
