import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_item_entity.freezed.dart';

@freezed
class InvoiceItemEntity with _$InvoiceItemEntity {
  const factory InvoiceItemEntity({
    @Default(InvoiceItemEntity.defaultName) String name,
    @Default(InvoiceItemEntity.defaultQuantity) int quantity,
    @Default(InvoiceItemEntity.defaultPrice) double price,
  }) = _InvoiceItemEntity;

  static const String defaultName = '';
  static const int defaultQuantity = 1;
  static const double defaultPrice = 0.0;
}
