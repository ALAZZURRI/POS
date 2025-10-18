import 'dart:async';
import '../entities/invoice_entity.dart';
import '../entities/invoice_item_entity.dart';

abstract class InvoicesRepository {
  
  Stream<List<InvoiceEntity>> getInvoicesList();

  Future<InvoiceEntity> getInvoiceById({
    required String invoiceId,
  });

  Future<void> createInvoice({
    required String invoiceNumber,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    double amount = 0.0,
    List<InvoiceItemEntity> items = const [],
  });

  Future<void> editInvoice({
    required String invoiceId,
    required String invoiceNumber,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    double amount = 0.0,
    List<InvoiceItemEntity> items = const [],
  });

  FutureOr<void> deleteInvoice({
    required String invoiceId,
  });
}
