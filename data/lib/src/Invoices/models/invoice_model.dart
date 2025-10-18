import 'package:freezed_annotation/freezed_annotation.dart';
import 'invoice_item_model.dart';

part 'invoice_model.freezed.dart';
part 'invoice_model.g.dart';

@freezed
class InvoiceModel with _$InvoiceModel {
  const InvoiceModel._();

  const factory InvoiceModel({
    @JsonKey(name: 'id') String? id, // UUID
    @JsonKey(name: 'user_name') @Default('') String userName,
    @JsonKey(name: 'user_phone') String? userPhone,
    @JsonKey(name: 'user_email') String? userEmail,
    @JsonKey(name: 'invoice_number') @Default('') String invoiceNumber,
    @JsonKey(name: 'issue_date') DateTime? issueDate,
    @JsonKey(name: 'status') @Default('unpaid') String status,
    @JsonKey(name: 'amount') @Default(0.0) double amount,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'items') List<InvoiceItemModel>? items,
  }) = _InvoiceModel;

  factory InvoiceModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceModelFromJson(json);
}
