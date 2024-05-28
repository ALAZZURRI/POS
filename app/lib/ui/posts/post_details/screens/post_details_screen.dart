import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';

@RoutePage()
class PostsDetailsScreen extends StatefulWidget {
  const PostsDetailsScreen({required this.postEntity, super.key});

  final PostEntity postEntity;

  @override
  State<StatefulWidget> createState() {
    return _PostsDetailsState();
  }
}

class _PostsDetailsState
    extends BasePageState<PostsDetailsScreen, PostDetailsBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(PostDetailsPageInitiated(postId: widget.postEntity.postID));
  }

  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      appBar: CommonAppBar(
        text: 'Post',
        leadingIcon: LeadingIcon.none,
      ),
      body: PostsDetailsBodyView(postEntity: widget.postEntity),
    );
    ;
  }
}
