import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'delete_invoice_use_case.freezed.dart';

@Injectable()
class DeleteInvoiceUseCase
    extends BaseFutureUseCase<DeleteInvoiceInput, DeleteInvoiceOutput> {
  const DeleteInvoiceUseCase(this._repository);

  final InvoicesRepository _repository;

  @protected
  @override
  Future<DeleteInvoiceOutput> buildUseCase(DeleteInvoiceInput input) async {
    // 🔹 حذف الفاتورة عبر الـRepository
    await _repository.deleteInvoice(invoiceId: input.invoiceId);

    return const DeleteInvoiceOutput();
  }
}

@freezed
class DeleteInvoiceInput extends BaseInput with _$DeleteInvoiceInput {
  const factory DeleteInvoiceInput({
    required String invoiceId,
  }) = _DeleteInvoiceInput;
}

@freezed
class DeleteInvoiceOutput extends BaseOutput with _$DeleteInvoiceOutput {
  const DeleteInvoiceOutput._();

  const factory DeleteInvoiceOutput() = _DeleteInvoiceOutput;
}
