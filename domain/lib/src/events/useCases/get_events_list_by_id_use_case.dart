import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../base/entity/paged_list.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../entities/event_entity.dart';
import '../repository/events_repository.dart';

part 'get_events_list_by_id_use_case.freezed.dart';

@Injectable()
class GetEventsListByIdUseCase
    extends BaseLoadMoreUseCase<GetEventsListByIdInput, EventEntity> {
  GetEventsListByIdUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final EventsRepository _repository;

  @protected
  @override
  Future<PagedList<EventEntity>> buildUseCase(GetEventsListByIdInput input) {
    return _repository.getEventListById(
      userId: input.id,
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetEventsListByIdInput extends BaseInput with _$GetEventsListByIdInput {
  const factory GetEventsListByIdInput({@Default('') String id}) =
      _GetEventsListByIdInput;
}
