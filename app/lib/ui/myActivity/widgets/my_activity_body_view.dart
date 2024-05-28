import 'package:flutter/material.dart';

import '../../../app.dart';

class MyActivityBodyView extends StatefulWidget {
  const MyActivityBodyView({super.key});

  @override
  _MyActivityBodyViewPageState createState() => _MyActivityBodyViewPageState();
}

class _MyActivityBodyViewPageState extends State<MyActivityBodyView>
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
        body: NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return [
          ..._buildSliverHeader(context),
        ];
      },
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TabBarView(
          controller: _tabController,
          children: const [
            MyEventsScreen(),
            MyPostsScreen(),
            MyCommunitiesScreen()
          ],
        ),
      ),
    ));
  }

  List<Widget> _buildSliverHeader(BuildContext context) {
    return [
      SliverPersistentHeader(
        delegate: MyTabBarDelegate(
          tabBar: TabBar(
            isScrollable: true,
            controller: _tabController,
            tabs: [
              Tab(text: S.current.my_events_label),
              Tab(text: S.current.my_posts_label),
              Tab(text: S.current.my_communities_label),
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
