import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/empty_widget.dart';
import '../../../common_view/list_view_loader.dart';
import '../../../common_view/paged_view/common_paged_sliver_list.dart';
import '../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../utils/app_style.dart';
import '../../posts/widgets/item_post_view.dart';

class HomeBodyView extends StatefulWidget {
  const HomeBodyView({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeBodyViewState();
  }
}

class _HomeBodyViewState extends BasePageState<HomeBodyView, HomeBloc> {
  late final _pagingController = CommonPagingController<PostEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const HomeContentPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const PostsLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) => previous.posts != current.posts,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.posts);
          },
        ),
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) =>
              previous.loadHomeException != current.loadHomeException,
          listener: (context, state) {
            _pagingController.error = state.loadHomeException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          previous.posts != current.posts ||
          previous.isShimmerLoading != current.isShimmerLoading ||
          previous.showEmpty != current.showEmpty,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () {
            final completer = Completer<void>();
            bloc.add(HomeContentPageRefreshed(completer: completer));
            return completer.future;
          },
          child: state.isShimmerLoading
              ? const ListViewLoader()
              : (state.showEmpty
                  ? SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: SizedBox(
                        height:
                            MediaQuery.of(context).size.height - kToolbarHeight,
                        child: const Center(
                          child: EmptyWidget(
                            message: 'No content available',
                            icon: Icons.event,
                          ),
                        ),
                      ),
                    )
                  : CustomScrollView(
                      physics: const BouncingScrollPhysics(),
                      slivers: <Widget>[
                        HomeSliverAppBar(),
                        SliverToBoxAdapter(
                          child: buildSliverToBoxAdapter(
                              context, state.upComingEvents),
                        ),
                        CommonPagedSliverList<PostEntity>(
                          pagingController: _pagingController,
                          itemBuilder: (context, item, index) => ItemPostView(
                            postEntity: item,
                            onLikePressed: () {
                              var numberOfLikes = 0;
                              if (!item.isLikedByCurrentUser) {
                                numberOfLikes = item.numberOfLikes + 1;
                              } else {
                                numberOfLikes = item.numberOfLikes - 1;
                              }
                              _pagingController.updateItemAt(
                                  index,
                                  item.copyWith(
                                      isLikedByCurrentUser:
                                          !item.isLikedByCurrentUser,
                                      numberOfLikes: numberOfLikes));
                              bloc.add(AddLikeButtonHomePressed(
                                  postId: item.postID));
                            },
                          ),
                        ),
                      ],
                    )),
        );
      },
    );
  }

  Container buildSliverToBoxAdapter(
      BuildContext context, List<EventEntity> upComingEvents) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimens.d8.responsive()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                    child: Text(
                  S.current.upcoming_events,
                  style: sectionTextStyle,
                )),
                Ink(
                  child: InkWell(
                      onTap: () {
                        navigator.push(const AppRouteInfo.events());
                      },
                      child: Text(S.current.see_all_label)),
                ),
              ],
            ),
            SizedBox(height: Dimens.d8.responsive()),
            _buildEventsList(upComingEvents),
            SizedBox(height: Dimens.d32.responsive()),
          ],
        ),
      ),
    );
  }

  SizedBox _buildEventsList(List<EventEntity> upComingEvents) {
    return SizedBox(
      height: Dimens.d332.responsive(),
      child: ListView.builder(
          itemCount: upComingEvents.length,
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, int index) {
            return SizedBox(
                child: ItemEventHomeView(
              eventEntity: upComingEvents[index],
            ));
          }),
    );
  }
}
