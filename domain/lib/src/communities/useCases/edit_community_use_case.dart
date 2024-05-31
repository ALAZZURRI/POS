import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'edit_community_use_case.freezed.dart';

@Injectable()
class EditCommunityUseCase
    extends BaseFutureUseCase<EditCommunityInput, EditCommunityOutput> {
  const EditCommunityUseCase(this._repository);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<EditCommunityOutput> buildUseCase(EditCommunityInput input) async {
    await _repository.editCommunity(
        id: input.id,
        title: input.title,
        about: input.about,
        coverImage: input.coverImage,
        logoImage: input.logoImage);

    return const EditCommunityOutput();
  }
}

@freezed
class EditCommunityInput extends BaseInput with _$EditCommunityInput {
  const factory EditCommunityInput({
    required String id,
    required String title,
    required String about,
    required File coverImage,
    required File logoImage,
  }) = _EditCommunityInput;
}

@freezed
class EditCommunityOutput extends BaseOutput with _$EditCommunityOutput {
  const EditCommunityOutput._();

  const factory EditCommunityOutput() = _EditCommunityOutput;
}
