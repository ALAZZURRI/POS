import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'add_comment_use_case.freezed.dart';

@Injectable()
class AddCommentUseCase
    extends BaseFutureUseCase<AddCommentInput, AddCommentOutput> {
  const AddCommentUseCase(this._repository);

  final PostsRepository _repository;

  @protected
  @override
  Future<AddCommentOutput> buildUseCase(AddCommentInput input) async {
    if (!ValidationUtils.isValidEmail(input.content)) {
      throw const ValidationException(
          ValidationExceptionKind.emptyCommentContent);
    }
    await _repository.addComment(
        postId: input.postId, content: input.content);
    return const AddCommentOutput();
  }
}

@freezed
class AddCommentInput extends BaseInput with _$AddCommentInput {
  const factory AddCommentInput({
    required String postId,
    required String content,
  }) = _AddCommentInput;
}

@freezed
class AddCommentOutput extends BaseOutput with _$AddCommentOutput {
  const AddCommentOutput._();

  const factory AddCommentOutput() = _AddCommentOutput;
}
