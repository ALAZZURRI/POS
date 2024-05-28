import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'add_like_use_case.freezed.dart';

@Injectable()
class AddLikeUseCase extends BaseFutureUseCase<AddLikeInput, AddLikeOutput> {
  const AddLikeUseCase(this._repository);

  final PostsRepository _repository;

  @protected
  @override
  Future<AddLikeOutput> buildUseCase(AddLikeInput input) async {
    await _repository.addLike(postId: input.postId);
    return const AddLikeOutput();
  }
}

@freezed
class AddLikeInput extends BaseInput with _$AddLikeInput {
  const factory AddLikeInput({
    required String postId,
  }) = _AddLikeInput;
}

@freezed
class AddLikeOutput extends BaseOutput with _$AddLikeOutput {
  const AddLikeOutput._();

  const factory AddLikeOutput() = _AddLikeOutput;
}
