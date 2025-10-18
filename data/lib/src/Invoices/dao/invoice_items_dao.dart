import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../database/app_database.dart';
import '../../database/tables/invoice_items_table.dart';


part 'invoice_items_dao.g.dart';

@Injectable()
@DriftAccessor(tables: [InvoiceItemsTable])
class InvoiceItemsDao extends DatabaseAccessor<AppDatabase>
    with _$InvoiceItemsDaoMixin {
      
  InvoiceItemsDao(super.db);

  Future<List<InvoiceItemsTableData>> getItemsByInvoice(String id) =>
      (select(invoiceItemsTable)..where((tbl) => tbl.invoiceId.equals(id))).get();

  Future<void> insertItems(List<InvoiceItemsTableCompanion> items) async {
    await batch((batch) => batch.insertAll(invoiceItemsTable, items));
  }

  Future<int> deleteItemsByInvoice(String invoiceId) =>
      (delete(invoiceItemsTable)..where((tbl) => tbl.invoiceId.equals(invoiceId))).go();
}
