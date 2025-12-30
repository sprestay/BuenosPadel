import '../database.dart';

class GameInvitesTable extends SupabaseTable<GameInvitesRow> {
  @override
  String get tableName => 'gameInvites';

  @override
  GameInvitesRow createRow(Map<String, dynamic> data) => GameInvitesRow(data);
}

class GameInvitesRow extends SupabaseDataRow {
  GameInvitesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GameInvitesTable();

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
