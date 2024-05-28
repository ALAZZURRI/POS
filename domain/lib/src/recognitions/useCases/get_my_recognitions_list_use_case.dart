import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/entity/paged_list.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_my_recognitions_list_use_case.freezed.dart';

@Injectable()
class GetMyRecognitionsListUseCase
    extends BaseLoadMoreUseCase<GetMyRecognitionsListUseInput, RecognitionEntity> {
  GetMyRecognitionsListUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final RecognitionsRepository _repository;

  @protected
  @override
  Future<PagedList<RecognitionEntity>> buildUseCase(
      GetMyRecognitionsListUseInput input) {
    return _repository.getMyRecognitionsList(
      userId: input.userId,
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetMyRecognitionsListUseInput extends BaseInput
    with _$GetMyRecognitionsListUseInput {
  const factory GetMyRecognitionsListUseInput({required String userId}) = _GetMyRecognitionsListUseInput;
}
