import '../database.dart';

class PurchasesTable extends SupabaseTable<PurchasesRow> {
  @override
  String get tableName => 'purchases';

  @override
  PurchasesRow createRow(Map<String, dynamic> data) => PurchasesRow(data);
}

class PurchasesRow extends SupabaseDataRow {
  PurchasesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PurchasesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get user => getField<int>('user');
  set user(int? value) => setField<int>('user', value);

  int? get isMerch => getField<int>('isMerch');
  set isMerch(int? value) => setField<int>('isMerch', value);

  int? get isInventory => getField<int>('isInventory');
  set isInventory(int? value) => setField<int>('isInventory', value);

  int? get isAbonement => getField<int>('isAbonement');
  set isAbonement(int? value) => setField<int>('isAbonement', value);

  DateTime? get isAbonementEnd => getField<DateTime>('isAbonementEnd');
  set isAbonementEnd(DateTime? value) =>
      setField<DateTime>('isAbonementEnd', value);

  DateTime? get isInventoryStart => getField<DateTime>('isInventoryStart');
  set isInventoryStart(DateTime? value) =>
      setField<DateTime>('isInventoryStart', value);

  DateTime? get isInventoryEnd => getField<DateTime>('isInventoryEnd');
  set isInventoryEnd(DateTime? value) =>
      setField<DateTime>('isInventoryEnd', value);

  String? get code => getField<String>('code');
  set code(String? value) => setField<String>('code', value);

  int? get isGame => getField<int>('isGame');
  set isGame(int? value) => setField<int>('isGame', value);

  int? get isCourtReserve => getField<int>('isCourtReserve');
  set isCourtReserve(int? value) => setField<int>('isCourtReserve', value);

  int? get club => getField<int>('club');
  set club(int? value) => setField<int>('club', value);

  int? get isAbonementRentsQuantity =>
      getField<int>('isAbonementRentsQuantity');
  set isAbonementRentsQuantity(int? value) =>
      setField<int>('isAbonementRentsQuantity', value);

  int? get isAbonementTrainingsQuantity =>
      getField<int>('isAbonementTrainingsQuantity');
  set isAbonementTrainingsQuantity(int? value) =>
      setField<int>('isAbonementTrainingsQuantity', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  bool get isUsed => getField<bool>('isUsed')!;
  set isUsed(bool value) => setField<bool>('isUsed', value);

  DateTime? get lastTimeToGet => getField<DateTime>('lastTimeToGet');
  set lastTimeToGet(DateTime? value) =>
      setField<DateTime>('lastTimeToGet', value);

  int? get isTrainer => getField<int>('isTrainer');
  set isTrainer(int? value) => setField<int>('isTrainer', value);

  DateTime? get isTrainerDateTime => getField<DateTime>('isTrainerDateTime');
  set isTrainerDateTime(DateTime? value) =>
      setField<DateTime>('isTrainerDateTime', value);

  String? get abonementName => getField<String>('abonementName');
  set abonementName(String? value) => setField<String>('abonementName', value);
}
