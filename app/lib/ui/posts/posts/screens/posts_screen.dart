import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PostsScreenState();
  }
}

class _PostsScreenState extends BasePageState<PostsScreen, PostDetailsBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: buildCustomAppBar(
          context: context,
          title: S.current.posts_label,
          onLeadingPressed: () {},
        ),
        body: const PostsBodyView(),
      ),
    );
  }
}
