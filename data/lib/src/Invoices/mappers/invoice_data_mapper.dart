import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';
import '../../../../../../data.dart';

@Injectable()
class InvoiceDataMapper extends BaseDataMapper<InvoicesTableData, InvoiceEntity> {
  InvoiceDataMapper();

  @override
  InvoiceEntity mapToEntity(InvoicesTableData? data) {
    if (data == null) {
      return  const InvoiceEntity();
    }
    return InvoiceEntity(
      id: data.id,
      customerName: data.customerName,
      customerPhone: data.customerPhone,
      customerEmail: data.customerEmail,
      invoiceNumber: data.invoiceNumber,
      amount: data.amount,
      createdAt: data.createdAt,
      items: [],
    );
  }
}
