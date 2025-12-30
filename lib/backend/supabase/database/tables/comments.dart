import '../database.dart';

class CommentsTable extends SupabaseTable<CommentsRow> {
  @override
  String get tableName => 'comments';

  @override
  CommentsRow createRow(Map<String, dynamic> data) => CommentsRow(data);
}

class CommentsRow extends SupabaseDataRow {
  CommentsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CommentsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get toWhom => getField<int>('toWhom');
  set toWhom(int? value) => setField<int>('toWhom', value);

  int? get byWhom => getField<int>('byWhom');
  set byWhom(int? value) => setField<int>('byWhom', value);

  String? get text => getField<String>('text');
  set text(String? value) => setField<String>('text', value);

  int? get rating => getField<int>('rating');
  set rating(int? value) => setField<int>('rating', value);
}
