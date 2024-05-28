import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/remote/lookups_remote_data_source.dart';

@LazySingleton(as: LookupsRepository)
class LookupsRepositoryImpl implements LookupsRepository {
  LookupsRepositoryImpl(this._profileRemoteDataSource);

  final LookupsRemoteDataSource _profileRemoteDataSource;

  @override
  Future<List<InterestEntity>> getInterestsList() async {
    return await _profileRemoteDataSource.getInterestsList();
  }

  @override
  Future<List<SkillEntity>> getSkillsList() async {
    return await _profileRemoteDataSource.getSkillsList();
  }
}
