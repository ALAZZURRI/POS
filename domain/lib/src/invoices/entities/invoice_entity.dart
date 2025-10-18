import 'package:freezed_annotation/freezed_annotation.dart';
import 'invoice_item_entity.dart';

part 'invoice_entity.freezed.dart';

@freezed
class InvoiceEntity with _$InvoiceEntity {
  const factory InvoiceEntity({
    @Default('') String id,
    @Default('') String customerName,
    String? customerPhone,
    String? customerEmail,
    @Default('') String invoiceNumber,
    @Default(0.0) double amount,
    @Default(null) DateTime? createdAt,
    @Default([]) List<InvoiceItemEntity> items,
  }) = _InvoiceEntity;

static const String defaultId = ''; 
static const String defaultCustomerName = '';
static const String? defaultCustomerPhone = null;
static const String? defaultCustomerEmail = null;
static const String defaultInvoiceNumber = '';
static const double defaultAmount = 0.0;
static const DateTime? defaultCreatedAt = null;
static const List<InvoiceItemEntity> defaultItems = [];

}
