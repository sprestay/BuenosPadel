import '../database.dart';

class ClubsTable extends SupabaseTable<ClubsRow> {
  @override
  String get tableName => 'clubs';

  @override
  ClubsRow createRow(Map<String, dynamic> data) => ClubsRow(data);
}

class ClubsRow extends SupabaseDataRow {
  ClubsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ClubsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get address => getField<String>('address');
  set address(String? value) => setField<String>('address', value);

  int? get courtsQuantity => getField<int>('courtsQuantity');
  set courtsQuantity(int? value) => setField<int>('courtsQuantity', value);

  String? get schedule => getField<String>('schedule');
  set schedule(String? value) => setField<String>('schedule', value);

  String? get latlng => getField<String>('latlng');
  set latlng(String? value) => setField<String>('latlng', value);

  int? get rating => getField<int>('rating');
  set rating(int? value) => setField<int>('rating', value);

  int? get commentsQuantity => getField<int>('commentsQuantity');
  set commentsQuantity(int? value) => setField<int>('commentsQuantity', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  String? get phone => getField<String>('phone');
  set phone(String? value) => setField<String>('phone', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get desk => getField<String>('desk');
  set desk(String? value) => setField<String>('desk', value);

  int? get admin => getField<int>('admin');
  set admin(int? value) => setField<int>('admin', value);
}
