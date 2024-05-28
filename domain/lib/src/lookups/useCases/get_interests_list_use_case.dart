import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_interests_list_use_case.freezed.dart';

@Injectable()
class GetInterestsListUseCase
    extends BaseFutureUseCase<GetInterestsListInput, GetInterestsListOutput> {
  const GetInterestsListUseCase(this._repository);

  final LookupsRepository _repository;

  @protected
  @override
  Future<GetInterestsListOutput> buildUseCase(GetInterestsListInput input) async {
    final interests = await _repository.getInterestsList();

    return GetInterestsListOutput(interests);
  }
}

@freezed
class GetInterestsListInput extends BaseInput with _$GetInterestsListInput {
  const factory GetInterestsListInput() = _GetInterestsListInput;
}

@freezed
class GetInterestsListOutput extends BaseOutput with _$GetInterestsListOutput {
  const GetInterestsListOutput._();

  const factory GetInterestsListOutput( List<InterestEntity> interests) = _GetInterestsListOutput;
}
