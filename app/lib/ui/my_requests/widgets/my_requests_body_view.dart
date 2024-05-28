import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../communities/communities_invitations/screen/communities_invitations_screen.dart';

class MyRequestsBodyView extends StatefulWidget {
  const MyRequestsBodyView({super.key});

  @override
  _MyRequestsBodyViewPageState createState() => _MyRequestsBodyViewPageState();
}

class _MyRequestsBodyViewPageState extends State<MyRequestsBodyView>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
          children: [
            const CommunitiesInvitationsScreen(),
            const MyRequestsCommunitiesScreen(),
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
            isScrollable: false,
            controller: _tabController,
            tabs: [
              Tab(text: S.current.communities_invitations_label),
              Tab(text: S.current.my_posts_label),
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
