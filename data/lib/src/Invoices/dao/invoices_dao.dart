import 'package:data/src/database/tables/invoices_table.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../database/app_database.dart';

part 'invoices_dao.g.dart';

@Injectable()
@DriftAccessor(tables: [InvoicesTable])
class InvoicesDao extends DatabaseAccessor<AppDatabase> with _$InvoicesDaoMixin {
  InvoicesDao(super.db);

  Stream<List<InvoicesTableData>> getAllInvoices() => select(invoicesTable).watch();

  Future<InvoicesTableData?> getInvoiceById(String id) =>
      (select(invoicesTable)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

  Future<InvoicesTableData?> insertInvoice(InvoicesTableCompanion entry) =>
      into(invoicesTable).insertReturningOrNull(entry);

  Future<int> deleteInvoiceById(String id) =>
      (delete(invoicesTable)..where((tbl) => tbl.id.equals(id))).go();

  Future<int> updateInvoiceById(String id, InvoicesTableCompanion updatedFields) {
    return (update(invoicesTable)..where((tbl) => tbl.id.equals(id)))
        .write(updatedFields);
  }
}
