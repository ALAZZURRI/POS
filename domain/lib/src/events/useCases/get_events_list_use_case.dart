import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../base/entity/paged_list.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../entities/event_entity.dart';
import '../repository/events_repository.dart';

part 'get_events_list_use_case.freezed.dart';

@Injectable()
class GetEventsListUseCase
    extends BaseLoadMoreUseCase<GetEventsInput, EventEntity> {
  GetEventsListUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final EventsRepository _repository;

  @protected
  @override
  Future<PagedList<EventEntity>> buildUseCase(GetEventsInput input) {
    return _repository.getEventList(
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetEventsInput extends BaseInput with _$GetEventsInput {
  const factory GetEventsInput() = _GetEventsInput;
}
