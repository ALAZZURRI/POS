import 'package:drift/drift.dart';
import 'invoices_table.dart';

class InvoiceItemsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get invoiceId => text().references(InvoicesTable, #id)();
  TextColumn get name => text()();
  RealColumn get price => real()();
  IntColumn get quantity => integer()();
}
