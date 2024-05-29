import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/paged_view/common_paged_sliver_list.dart';
import '../../../common_view/paged_view/controller/common_paging_controller.dart';
import 'post_header.dart';

class PostsDetailsBodyView extends StatefulWidget {
  const PostsDetailsBodyView({required this.postEntity, super.key});

  final PostEntity postEntity;

  @override
  State<StatefulWidget> createState() {
    return _PostsDetailsBodyViewState();
  }
}

class _PostsDetailsBodyViewState
    extends BasePageState<PostsDetailsBodyView, PostDetailsBloc> {
  late final _pagingController = CommonPagingController<CommentEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(PostDetailsPageInitiated(postId: widget.postEntity.postID));
    _pagingController.listen(
      onLoadMore: () =>
          bloc.add(PostDetailsLoadMore(postId: widget.postEntity.postID)),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<PostDetailsBloc, PostDetailsState>(
          listenWhen: (previous, current) =>
              previous.comments != current.comments,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.comments);
          },
        ),
        BlocListener<PostDetailsBloc, PostDetailsState>(
          listenWhen: (previous, current) =>
              previous.loadCommentsException != current.loadCommentsException,
          listener: (context, state) {
            _pagingController.error = state.loadCommentsException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<PostDetailsBloc, PostDetailsState>(
      buildWhen: (previous, current) =>
          previous.comments != current.comments ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return Column(
          children: [
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: <Widget>[
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        PostHeader(
                          entity: widget.postEntity,
                        ),
                        const Divider(
                          color: Colors.black12,
                        ),
                      ],
                    ),
                  ),
                  CommonPagedSliverList<CommentEntity>(
                    pagingController: _pagingController,
                    itemBuilder: (context, item, index) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ItemCommentView(
                        commentEntity: item,
                        onAddCommentCallback: (commentEntity) {},
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
