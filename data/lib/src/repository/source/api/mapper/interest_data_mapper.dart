import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../lookups/models/remote_interest_model.dart';

@Injectable()
class InterestDataMapper
    extends BaseDataMapper<RemoteInterestModel, InterestEntity> {
  InterestDataMapper();

  @override
  InterestEntity mapToEntity(RemoteInterestModel? data) {
    return InterestEntity(
      id: data?.id ?? InterestEntity.defaultId,
      userId: data?.userId ?? InterestEntity.defaultUserId,
      interestId: data?.interestId ?? InterestEntity.defaultInterestId,
      interestName: data?.interestName ?? InterestEntity.defaultInterestName,
    );
  }
}
