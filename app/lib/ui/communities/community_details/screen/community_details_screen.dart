import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';

@RoutePage()
class CommunityDetailsScreen extends StatefulWidget {
  const CommunityDetailsScreen({required this.communityEntity, super.key});

  final CommunityEntity communityEntity;

  @override
  State<StatefulWidget> createState() {
    return _CommunityDetailsScreenState();
  }
}

class _CommunityDetailsScreenState
    extends BasePageState<CommunityDetailsScreen, CommunityDetailsBloc> {
  late final _pagingController =
      CommonPagingController<CommunityMembersEntity>()..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(CommunityDetailsPageInitiated(
        communityId: widget.communityEntity.communityId));
    _pagingController.listen(
      onLoadMore: () => bloc.add(CommunityMembersLoadMore(
          communityId: widget.communityEntity.communityId)),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CommunityDetailsBloc, CommunityDetailsState>(
          listenWhen: (previous, current) {
            return previous.communityMembers != current.communityMembers;
          },
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.communityMembers);
          },
        ),
        BlocListener<CommunityDetailsBloc, CommunityDetailsState>(
          listenWhen: (previous, current) =>
              previous.loadCommunityMembersException !=
              current.loadCommunityMembersException,
          listener: (context, state) {
            _pagingController.error = state.loadCommunityMembersException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      body: CommunityDetailsBodyView(
        bloc: bloc,
        pagingController: _pagingController,
        communityEntity: widget.communityEntity,
      ),
    );
  }
}
