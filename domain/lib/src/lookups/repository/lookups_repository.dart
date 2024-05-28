import 'dart:async';

import '../../../domain.dart';

abstract class LookupsRepository {
  Future<List<SkillEntity>> getSkillsList();
  Future<List<InterestEntity>> getInterestsList();
}
