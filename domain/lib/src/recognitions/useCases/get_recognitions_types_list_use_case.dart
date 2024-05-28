import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_recognitions_types_list_use_case.freezed.dart';

@Injectable()
class GetRecognitionTypesList extends BaseFutureUseCase<
    GetRecognitionTypesListInput, GetRecognitionTypesListOutput> {
  const GetRecognitionTypesList(this._repository);

  final RecognitionsRepository _repository;

  @protected
  @override
  Future<GetRecognitionTypesListOutput> buildUseCase(
      GetRecognitionTypesListInput input) async {
    await _repository.getRecognitionTypesList();

    return const GetRecognitionTypesListOutput();
  }
}

@freezed
class GetRecognitionTypesListInput extends BaseInput
    with _$GetRecognitionTypesListInput {
  const factory GetRecognitionTypesListInput() = _GetRecognitionTypesListInput;
}

@freezed
class GetRecognitionTypesListOutput extends BaseOutput
    with _$GetRecognitionTypesListOutput {
  const GetRecognitionTypesListOutput._();

  const factory GetRecognitionTypesListOutput() =
      _GetRecognitionTypesListOutput;
}
