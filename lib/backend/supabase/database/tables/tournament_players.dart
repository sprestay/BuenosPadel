import '../database.dart';

class TournamentPlayersTable extends SupabaseTable<TournamentPlayersRow> {
  @override
  String get tableName => 'tournamentPlayers';

  @override
  TournamentPlayersRow createRow(Map<String, dynamic> data) =>
      TournamentPlayersRow(data);
}

class TournamentPlayersRow extends SupabaseDataRow {
  TournamentPlayersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TournamentPlayersTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  int? get tournament => getField<int>('tournament');
  set tournament(int? value) => setField<int>('tournament', value);

  bool? get isEnded => getField<bool>('isEnded');
  set isEnded(bool? value) => setField<bool>('isEnded', value);

  int? get place => getField<int>('place');
  set place(int? value) => setField<int>('place', value);
}
