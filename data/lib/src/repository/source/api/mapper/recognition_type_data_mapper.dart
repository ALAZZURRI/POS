import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../recognitions/models/remote_recognition_type_model.dart';

@Injectable()
class RecognitionTypeDataMapper
    extends BaseDataMapper<RemoteRecognitionTypeModel, RecognitionTypeEntity> {
  RecognitionTypeDataMapper();

  @override
  RecognitionTypeEntity mapToEntity(RemoteRecognitionTypeModel? data) {
    return RecognitionTypeEntity(
      recognitionTypeId:
          data?.recognitionTypeId ?? RecognitionTypeEntity.defaultId,
      title: data?.title ?? RecognitionTypeEntity.defaulTtitle,
    );
  }
}
