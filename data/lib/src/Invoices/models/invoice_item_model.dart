import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_item_model.freezed.dart';
part 'invoice_item_model.g.dart';

@freezed
class InvoiceItemModel with _$InvoiceItemModel {
  const InvoiceItemModel._();

  const factory InvoiceItemModel({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'invoice_id') int? invoiceId,
    @JsonKey(name: 'description') required String description,
    @JsonKey(name: 'quantity') @Default(1) int quantity,
    @JsonKey(name: 'unit_price') required double unitPrice,
    @JsonKey(name: 'total_price') double? totalPrice,
  }) = _InvoiceItemModel;

  factory InvoiceItemModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceItemModelFromJson(json);

  double get computedTotal => (unitPrice * quantity);
}
