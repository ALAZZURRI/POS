import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'delete_post_use_case.freezed.dart';

@Injectable()
class DeletePostUseCase
    extends BaseFutureUseCase<DeletePostInput, DeletePostOutput> {
  const DeletePostUseCase(this._repository);

  final PostsRepository _repository;

  @protected
  @override
  Future<DeletePostOutput> buildUseCase(
      DeletePostInput input) async {
    await _repository.deletePost(id: input.id);

    return const DeletePostOutput();
  }
}

@freezed
class DeletePostInput extends BaseInput with _$DeletePostInput {
  const factory DeletePostInput({
    required String id,
  }) = _DeletePostInput;
}

@freezed
class DeletePostOutput extends BaseOutput
    with _$DeletePostOutput {
  const DeletePostOutput._();

  const factory DeletePostOutput() = _DeletePostOutput;
}
