import 'dart:async';

import 'package:domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../database/app_database.dart';
import '../datasource/local/invoices_local_data_source.dart';
import '../mappers/invoice_data_mapper.dart';
import '../mappers/invoice_item_mapper.dart';

@LazySingleton(as: InvoicesRepository)
class InvoicesRepositoryImpl implements InvoicesRepository {
  final InvoiceLocalDataSource _invoiceLocalDataSource;

  InvoicesRepositoryImpl(this._invoiceLocalDataSource, this._invoiceDataMapper,
      this._invoiceItemDataMapper);
  final InvoiceDataMapper _invoiceDataMapper;
  final InvoiceItemDataMapper _invoiceItemDataMapper;

  @override
  Future<void> createInvoice(
      {double amount = 0.0,
      required String customerEmail,
      required String customerName,
      required String customerPhone,
      required String invoiceNumber,
      List<InvoiceItemEntity> items = const []}) async {
    final companion = InvoicesTableCompanion.insert(
      customerName: Value(customerName),
      customerPhone: Value(customerPhone),
      customerEmail: Value(customerEmail),
      invoiceNumber: invoiceNumber,
      amount: Value(amount),
    );

    final invoice = await _invoiceLocalDataSource.insertInvoice(companion);

    print("Items ${items}");

    if (invoice != null && items.isNotEmpty) {
      final itemCompanions = items
          .map((item) => InvoiceItemsTableCompanion.insert(
                invoiceId: invoice.id,
                name: item.name,
                price: item.price,
                quantity: item.quantity,
              ))
          .toList();

      await _invoiceLocalDataSource.insertInvoiceItems(itemCompanions);
    }
  }

  @override
  Future<void> deleteInvoice({required String invoiceId}) async {
    await _invoiceLocalDataSource.deleteInvoiceById(invoiceId);
  }

  @override
  Future<void> editInvoice({
    double amount = 0.0,
    required String invoiceId,
    required String customerEmail,
    required String customerName,
    required String customerPhone,
    required String invoiceNumber,
    List<InvoiceItemEntity> items = const [],
  }) async {
    final companion = InvoicesTableCompanion(
      customerName: Value(customerName),
      customerPhone: Value(customerPhone),
      customerEmail: Value(customerEmail),
      invoiceNumber: Value(invoiceNumber),
      amount: Value(amount),
    );

    await _invoiceLocalDataSource.updateInvoiceById(invoiceNumber, companion);

    // Optional: update items if needed
    if (items.isNotEmpty) {
      // You can reinsert all items after deleting old ones
      // await _invoiceItemsLocalDataSource.deleteItemsByInvoice(invoiceNumber);
      // for (var item in items) {
      //   final itemCompanion = InvoiceItemsTableCompanion.insert(
      //     invoiceId: Value(invoiceNumber),
      //     name: Value(item.description),
      //     price: Value(item.unitPrice),
      //     quantity: Value(item.quantity),
      //   );
      //   await _invoiceItemsLocalDataSource.insertInvoiceItem(itemCompanion);
      // }
    }
  }

 @override
Future<InvoiceEntity> getInvoiceById({required String invoiceId}) async {
  final invoiceData = await _invoiceLocalDataSource.getInvoiceById(invoiceId);
  final invoiceItems = await _invoiceLocalDataSource.getInvoicItemsById(invoiceId);
  final mappedInvoice = _invoiceDataMapper.mapToEntity(invoiceData).copyWith(
    items: _invoiceItemDataMapper.mapToListEntity(invoiceItems),
  );

  return mappedInvoice;
}

  @override
  Stream<List<InvoiceEntity>> getInvoicesList() {
    return _invoiceLocalDataSource.getAllInvoices().asyncMap((invoices) async {
      final List<InvoiceEntity> entities = [];

      for (final invoice in invoices) {
        final invoiceItems =
            await _invoiceLocalDataSource.getInvoicItemsById(invoice.id);
        final mappedInvoice = _invoiceDataMapper.mapToEntity(invoice).copyWith(
            items: _invoiceItemDataMapper
                .mapToListEntity(invoiceItems));

        entities.add(mappedInvoice);
      }

      return entities;
    });
  }
}
