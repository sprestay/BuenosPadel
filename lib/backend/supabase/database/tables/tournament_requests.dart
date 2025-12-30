import '../database.dart';

class TournamentRequestsTable extends SupabaseTable<TournamentRequestsRow> {
  @override
  String get tableName => 'tournamentRequests';

  @override
  TournamentRequestsRow createRow(Map<String, dynamic> data) =>
      TournamentRequestsRow(data);
}

class TournamentRequestsRow extends SupabaseDataRow {
  TournamentRequestsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TournamentRequestsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  int? get tournament => getField<int>('tournament');
  set tournament(int? value) => setField<int>('tournament', value);
}
