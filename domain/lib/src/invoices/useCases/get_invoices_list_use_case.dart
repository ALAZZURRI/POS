import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/stream/base_stream_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_invoices_list_use_case.freezed.dart';

@Injectable()
class GetInvoicesListUseCase
    extends BaseStreamUseCase<GetInvoicesListInput, GetInvoiceListOutput> {
  GetInvoicesListUseCase(this._repository);

  final InvoicesRepository _repository;

  @protected
  @override
  Stream<GetInvoiceListOutput> buildUseCase(GetInvoicesListInput input) async* {
    await for (final invoices in _repository.getInvoicesList()) {
      yield GetInvoiceListOutput(invoices);
    }
  }
}

@freezed
class GetInvoicesListInput extends BaseInput with _$GetInvoicesListInput {
  const factory GetInvoicesListInput() = _GetInvoicesListInput;
}

@freezed
class GetInvoiceListOutput extends BaseOutput with _$GetInvoiceListOutput {
  const GetInvoiceListOutput._();

  const factory GetInvoiceListOutput(List<InvoiceEntity>? invoices) =
      _GetInvoicesListOutput;
}
