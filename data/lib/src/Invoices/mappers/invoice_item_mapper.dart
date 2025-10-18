import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';
import '../../../../../../data.dart';

@Injectable()
class InvoiceItemDataMapper extends BaseDataMapper<InvoiceItemsTableData, InvoiceItemEntity> {

  InvoiceItemDataMapper();

  @override
  InvoiceItemEntity mapToEntity(InvoiceItemsTableData? data) {
    if (data == null) {
      return const InvoiceItemEntity(
        name: InvoiceItemEntity.defaultName,
        quantity: InvoiceItemEntity.defaultQuantity,
        price: InvoiceItemEntity.defaultPrice,
      ); 
    }

    return InvoiceItemEntity(
      name: data.name,
      quantity: data.quantity,
      price: data.price,
    );
  }

  @override
  List<InvoiceItemEntity> mapToListEntity(List<InvoiceItemsTableData>? dataList) {
    if (dataList == null) {
      return [];
    }
    return dataList.map((e) => mapToEntity(e)).toList();
  }
}
