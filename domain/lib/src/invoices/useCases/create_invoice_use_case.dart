
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'create_invoice_use_case.freezed.dart';

@Injectable()
class CreateInvoiceUseCase
    extends BaseFutureUseCase<CreateInvoiceInput, CreateInvoiceOutput> {
  const CreateInvoiceUseCase(this._repository);

  final InvoicesRepository _repository;

  @protected
  @override
  Future<CreateInvoiceOutput> buildUseCase(CreateInvoiceInput input) async {
    await _repository.createInvoice(
      invoiceNumber: input.invoiceNumber,
      customerName: input.customerName,
      customerPhone: input.customerPhone,
      customerEmail: input.customerEmail,
      amount: input.amount,
      items: input.items ?? const [],
    );

    return const CreateInvoiceOutput();
  }
}

@freezed
class CreateInvoiceInput extends BaseInput with _$CreateInvoiceInput {
  const factory CreateInvoiceInput({
    required String invoiceNumber,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    required double amount,
    List<InvoiceItemEntity>? items,
  }) = _CreateInvoiceInput;
}

@freezed
class CreateInvoiceOutput extends BaseOutput with _$CreateInvoiceOutput {
  const CreateInvoiceOutput._();

  const factory CreateInvoiceOutput() = _CreateInvoiceOutput;
}
