import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';

@RoutePage()
class EventsDetailsScreen extends StatefulWidget {
  const EventsDetailsScreen({required this.eventEntity, super.key});

  final EventEntity eventEntity;

  @override
  State<StatefulWidget> createState() {
    return _EventsDetailsScreenState();
  }
}

class _EventsDetailsScreenState
    extends BasePageState<EventsDetailsScreen, EventsDetailsBloc> {
  late final _pagingController = CommonPagingController<EventAttendeesEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(EventsDetailsPageInitiated(eventId: widget.eventEntity.eventId));
    _pagingController.listen(
      onLoadMore: () =>
          bloc.add(EventAttendeesLoadMore(eventId: widget.eventEntity.eventId)),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<EventsDetailsBloc, EventsDetailsState>(
          listenWhen: (previous, current) {
            return previous.eventAttendees != current.eventAttendees;
          },
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.eventAttendees);
          },
        ),
        BlocListener<EventsDetailsBloc, EventsDetailsState>(
          listenWhen: (previous, current) =>
              previous.loadEventAttendeesException !=
              current.loadEventAttendeesException,
          listener: (context, state) {
            _pagingController.error = state.loadEventAttendeesException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      body: EventsDetailsBodyView(
        bloc: bloc,
        pagingController: _pagingController,
        eventEntity: widget.eventEntity,
      ),
    );
  }
}
