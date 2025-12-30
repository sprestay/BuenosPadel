import '../database.dart';

class GameRequestsTable extends SupabaseTable<GameRequestsRow> {
  @override
  String get tableName => 'gameRequests';

  @override
  GameRequestsRow createRow(Map<String, dynamic> data) => GameRequestsRow(data);
}

class GameRequestsRow extends SupabaseDataRow {
  GameRequestsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GameRequestsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get game => getField<int>('game');
  set game(int? value) => setField<int>('game', value);

  int? get userRequest => getField<int>('userRequest');
  set userRequest(int? value) => setField<int>('userRequest', value);
}
