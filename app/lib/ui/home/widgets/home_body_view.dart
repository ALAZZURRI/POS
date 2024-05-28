import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../common_view/common_scaffold.dart';
import '../../../common_view/empty_widget.dart';
import '../../../common_view/list_view_loader.dart';
import '../../../common_view/paged_view/common_paged_sliver_list.dart';
import '../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../utils/app_style.dart';
import '../../posts/widgets/item_post_view.dart';

class HomeBodyView extends BaseWidget {
  HomeBodyView({required this.bloc, required this.pagingController, super.key});
  final HomeBloc bloc;
  final CommonPagingController<PostEntity> pagingController;

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          navigator.push(const AppRouteInfo.createPost());
        },
        backgroundColor: AppColors.defaultAppColor.primaryColor,
        foregroundColor: AppColors.white,
        child: const Icon(Icons.add),
      ),
      backgroundColor: AppColors.white,
      body: BlocBuilder<HomeBloc, HomeState>(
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
                          height: MediaQuery.of(context).size.height -
                              kToolbarHeight,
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
                            pagingController: pagingController,
                            itemBuilder: (context, item, index) => ItemPostView(
                              postEntity: item,
                            ),
                          ),
                        ],
                      )),
          );
        },
      ),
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
            buildEventsList(upComingEvents),
            SizedBox(height: Dimens.d32.responsive()),
          ],
        ),
      ),
    );
  }

  SizedBox buildEventsList(List<EventEntity> upComingEvents) {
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
