import 'package:freezed_annotation/freezed_annotation.dart';

part 'intereste_entity.freezed.dart';

@freezed
class InterestEntity with _$InterestEntity {
  const factory InterestEntity({
    @Default(InterestEntity.defaultId) String id,
    @Default(InterestEntity.defaultUserId) String userId,
    @Default(InterestEntity.defaultInterestId) String interestId,
    @Default(InterestEntity.defaultInterestName) String interestName,
  }) = _InterestEntity;

  static const defaultId = '';
  static const defaultUserId = '';
  static const defaultInterestId = '';
  static const defaultInterestName = '';
}
