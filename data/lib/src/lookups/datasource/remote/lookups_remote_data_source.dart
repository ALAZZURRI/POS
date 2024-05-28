import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../repository/source/api/mapper/interest_data_mapper.dart';
import '../../../repository/source/api/mapper/skill_data_mapper.dart';

@LazySingleton(as: LookupsRemoteDataSource)
class LookupsRemoteDataSourceImpl implements LookupsRemoteDataSource {
  LookupsRemoteDataSourceImpl(
      this._appApiService, this._skillDataMapper, this._interestDataMapper);

  final AppApiService _appApiService;

  final SkillDataMapper _skillDataMapper;
  final InterestDataMapper _interestDataMapper;

  @override
  FutureOr<List<InterestEntity>> getInterestsList() async {
    final result = await _appApiService.getInterest();
    return _interestDataMapper.mapToListEntity(result?.data);
  }

  @override
  FutureOr<List<SkillEntity>> getSkillsList() async {
    final result = await _appApiService.getSkills();
    return _skillDataMapper.mapToListEntity(result?.data);
  }
}

abstract class LookupsRemoteDataSource {
  FutureOr<List<SkillEntity>> getSkillsList();
  FutureOr<List<InterestEntity>> getInterestsList();
}
