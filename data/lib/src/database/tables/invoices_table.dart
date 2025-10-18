import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

String generateUuid() => const Uuid().v4();

class InvoicesTable extends Table {
  TextColumn get id => text().clientDefault(() => generateUuid())();
  TextColumn get invoiceNumber => text()();
  TextColumn get customerName => text().withDefault(const Constant(''))();
  TextColumn get customerPhone => text().nullable()();
  TextColumn get customerEmail => text().nullable()();
  RealColumn get amount => real().withDefault(const Constant(0.0))();
  DateTimeColumn get createdAt =>
      dateTime().clientDefault(() => DateTime.now())();
}
