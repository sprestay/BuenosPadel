import '../database.dart';

class GamePlayerTable extends SupabaseTable<GamePlayerRow> {
  @override
  String get tableName => 'gamePlayer';

  @override
  GamePlayerRow createRow(Map<String, dynamic> data) => GamePlayerRow(data);
}

class GamePlayerRow extends SupabaseDataRow {
  GamePlayerRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GamePlayerTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get game => getField<int>('game');
  set game(int? value) => setField<int>('game', value);

  int? get player => getField<int>('player');
  set player(int? value) => setField<int>('player', value);

  bool? get isEnded => getField<bool>('isEnded');
  set isEnded(bool? value) => setField<bool>('isEnded', value);

  String? get score => getField<String>('score');
  set score(String? value) => setField<String>('score', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  bool? get isWinner => getField<bool>('isWinner');
  set isWinner(bool? value) => setField<bool>('isWinner', value);

  int? get myScore => getField<int>('myScore');
  set myScore(int? value) => setField<int>('myScore', value);

  int? get opponentScore => getField<int>('opponentScore');
  set opponentScore(int? value) => setField<int>('opponentScore', value);

  bool? get isCommented => getField<bool>('isCommented');
  set isCommented(bool? value) => setField<bool>('isCommented', value);

  DateTime? get isEndDateTime => getField<DateTime>('isEndDateTime');
  set isEndDateTime(DateTime? value) =>
      setField<DateTime>('isEndDateTime', value);
}
