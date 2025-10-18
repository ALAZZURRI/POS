
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'edit_invoice_use_case.freezed.dart';

@Injectable()
class EditInvoiceUseCase
    extends BaseFutureUseCase<EditInvoiceInput, EditInvoiceOutput> {
  const EditInvoiceUseCase(this._repository);

  final InvoicesRepository _repository;

  @protected
  @override
  Future<EditInvoiceOutput> buildUseCase(EditInvoiceInput input) async {
    await _repository.editInvoice(
      invoiceId: input.invoiceId,
      invoiceNumber: input.invoiceNumber,
      customerName: input.customerName,
      customerPhone: input.customerPhone,
      customerEmail: input.customerEmail,
      amount: input.amount,
      items: input.items ?? const [],
    );

    return const EditInvoiceOutput();
  }
}

@freezed
class EditInvoiceInput extends BaseInput with _$EditInvoiceInput {
  const factory EditInvoiceInput({
  required String invoiceId,
  required String invoiceNumber,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    required double amount,
    List<InvoiceItemEntity>? items,
  }) = _EditInvoiceInput;
}

@freezed
class EditInvoiceOutput extends BaseOutput with _$EditInvoiceOutput {
  const EditInvoiceOutput._();

  const factory EditInvoiceOutput() = _EditInvoiceOutput;
}
