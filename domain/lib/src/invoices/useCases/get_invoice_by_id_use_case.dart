import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_invoice_by_id_use_case.freezed.dart';

@Injectable()
class GetInvoiceByIdUseCase
    extends BaseFutureUseCase<GetInvoiceByIdInput, GetInvoiceOutput> {
  GetInvoiceByIdUseCase(this._repository);

  final InvoicesRepository _repository;

  @protected
  @override
  Future<GetInvoiceOutput> buildUseCase(GetInvoiceByIdInput input) async {
    final invoice = await _repository.getInvoiceById(invoiceId: input.invoiceId);
    return GetInvoiceOutput(invoice);

  }
}

@freezed
class GetInvoiceByIdInput extends BaseInput with _$GetInvoiceByIdInput {
  const factory GetInvoiceByIdInput({
    required String invoiceId,
  }) = _GetInvoiceByIdInput;
}

@freezed
class GetInvoiceOutput extends BaseOutput with _$GetInvoiceOutput {
  const GetInvoiceOutput._();

  const factory GetInvoiceOutput(InvoiceEntity? Invoices) = _GetInvoiceOutput;
}
