import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app.dart';
import 'profile_app_bar.dart';

class ProfileBodyView extends StatefulWidget {
  const ProfileBodyView({super.key});

  @override
  _ProfileBodyViewPageState createState() => _ProfileBodyViewPageState();
}

class _ProfileBodyViewPageState extends State<ProfileBodyView>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
        body: BlocBuilder<ProfileBloc, ProfileState>(
            buildWhen: (previous, current) =>
                previous.profile != current.profile ||
                previous.isShimmerLoading != current.isShimmerLoading,
            builder: (context, state) {
              return NestedScrollView(
                headerSliverBuilder:
                    (BuildContext context, bool innerBoxIsScrolled) {
                  return [
                    ProfileAppBar(
                      isMyProfile: false,
                      title: S.current.profile_label,
                      profile: state.profile,
                    ),
                    ..._buildSliverHeader(context),
                  ];
                },
                body: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      BioBodView(bio: state.profile.bio),
                      const MyPostsScreen(),
                      const EventsBodyView(),
                      MyRecognitionsBodyView(
                        userId: state.profile.id,
                      ),
                    ],
                  ),
                ),
              );
            }));
  }

  List<Widget> _buildSliverHeader(BuildContext context) {
    return [
      SliverPersistentHeader(
        delegate: MyTabBarDelegate(
          tabBar: TabBar(
            controller: _tabController,
            tabs: [
              Tab(text: S.current.bio_label),
              Tab(text: S.current.posts_label),
              Tab(text: S.current.events_label),
            ],
          ),
        ),
        pinned: true,
      ),
    ];
  }

  @override
  bool get wantKeepAlive => true;
}

class MyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  MyTabBarDelegate({required this.tabBar});

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
