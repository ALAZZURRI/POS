
import 'package:injectable/injectable.dart';
import '../../../database/app_database.dart';
import '../../dao/invoice_items_dao.dart';
import '../../dao/invoices_dao.dart';

@LazySingleton(as: InvoiceLocalDataSource)
class InvoiceLocalDataSourceImpl implements InvoiceLocalDataSource {
  InvoiceLocalDataSourceImpl(this._invoicesDao,this._invoiceItemsDao);

  final InvoicesDao _invoicesDao;
    final InvoiceItemsDao _invoiceItemsDao;

  @override
  Stream<List<InvoicesTableData>> getAllInvoices() {
    return _invoicesDao.getAllInvoices();
  }

  @override
  Future<InvoicesTableData?> getInvoiceById(String id) {
    return _invoicesDao.getInvoiceById(id);
  }

  @override
  Future<InvoicesTableData?> insertInvoice(InvoicesTableCompanion entry) {
    return _invoicesDao.insertInvoice(entry);
  }

  @override
  Future<int> updateInvoiceById(String id, InvoicesTableCompanion entry) {
    return _invoicesDao.updateInvoiceById(id, entry);
  }

  @override
  Future<int> deleteInvoiceById(String id) {
    return _invoicesDao.deleteInvoiceById(id);
  }
  
  @override
  Future<void> insertInvoiceItems(List<InvoiceItemsTableCompanion> items) {
    return _invoiceItemsDao.insertItems(items);
  }
  
  @override
  Future<List<InvoiceItemsTableData>> getInvoicItemsById(String id) {
     return _invoiceItemsDao.getItemsByInvoice(id);

  }
}

abstract class InvoiceLocalDataSource {
  Stream<List<InvoicesTableData>> getAllInvoices();

  Future<InvoicesTableData?> getInvoiceById(String id);

  Future<InvoicesTableData?> insertInvoice(InvoicesTableCompanion entry);

  Future<int> updateInvoiceById(String id, InvoicesTableCompanion entry);

  Future<int> deleteInvoiceById(String id);

  Future<void> insertInvoiceItems(List<InvoiceItemsTableCompanion> items);
  
  Future<List<InvoiceItemsTableData>> getInvoicItemsById(String id);


}
