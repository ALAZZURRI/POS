import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../recognitions/models/remote_recognitions_model.dart';

@Injectable()
class RecognitionDataMapper
    extends BaseDataMapper<RemoteRecognitionModel, RecognitionEntity> {
  RecognitionDataMapper();

  @override
  RecognitionEntity mapToEntity(RemoteRecognitionModel? data) {
    return RecognitionEntity(
      id: data?.id ?? RecognitionEntity.defaultId,
      message: data?.message ?? RecognitionEntity.defaultMessage,
      recognitionTypeName: data?.recognitionTypeName ??
          RecognitionEntity.defaultRecognitionTypeName,
      recognitionTypeIcon: data?.recognitionTypeIcon ??
          RecognitionEntity.defaultRecognitionTypeIcon,
      byIdName: data?.byIdName ?? RecognitionEntity.defaultByIdName,
      recognitiondDate: data?.recognitiondDate ?? 'N/A',
      amount: data?.amount ?? RecognitionEntity.defaultAmount,
    );
  }
}
