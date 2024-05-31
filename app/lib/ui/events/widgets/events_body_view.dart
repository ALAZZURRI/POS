import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import '../../../../common_view/paged_view/common_paged_list_view.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../../common_view/shimmer/shimmer_loading.dart';
import '../../../common_view/empty_widget.dart';
import '../../../common_view/list_view_loader.dart';
import '../../../common_view/loading_item.dart';

class EventsBodyView extends StatefulWidget {
  const EventsBodyView({super.key});

  @override
  State<StatefulWidget> createState() {
    return _EventsBodyViewState();
  }
}

class _EventsBodyViewState
    extends BasePageState<EventsBodyView, EventsListBloc> {
  late final _pagingController = CommonPagingController<EventEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const EventsListPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const EventsLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<EventsListBloc, EventsListState>(
          listenWhen: (previous, current) => previous.events != current.events,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.events);
          },
        ),
        BlocListener<EventsListBloc, EventsListState>(
          listenWhen: (previous, current) =>
              previous.loadEventsException != current.loadEventsException,
          listener: (context, state) {
            _pagingController.error = state.loadEventsException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<EventsListBloc, EventsListState>(
      buildWhen: (previous, current) =>
          previous.events != current.events ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return _buildRefreshIndicator(state);
      },
    );
  }

  Widget _buildRefreshIndicator(EventsListState state) => RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(EventsListPageRefreshed(completer: completer));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(EventsListState state) =>
      CommonPagedListView<EventEntity>(
        noItemsFoundIndicator: EmptyWidget(
          message: S.current.events_empty_title_label,
          icon: Icons.event,
        ),
        firstPageErrorIndicator: EmptyWidget(
          message: S.current.events_empty_title_label,
          icon: Icons.event,
        ),
        pagingController: _pagingController,
        itemBuilder: (context, event, index) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimens.d8.responsive(),
              vertical: Dimens.d4.responsive(),
            ),
            child: ShimmerLoading(
              isLoading: state.isShimmerLoading,
              loadingWidget: const LoadingItem(),
              child: ItemEventView(
                eventEntity: event,
                onEnrollCallback: (event) {
                  if (event.isEnroledEvent) {
                    _pagingController.updateItemAt(
                        index, event.copyWith(isEnroledEvent: false));
                    bloc.add(
                        LeaveFromEventButtonPressed(eventId: event.eventId));
                  } else {
                    _pagingController.updateItemAt(
                        index, event.copyWith(isEnroledEvent: true));
                    bloc.add(EnrollEventButtonPressed(eventId: event.eventId));
                  }
                },
              ),
            ),
          );
        },
      );
}
