import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/paged_view/common_paged_sliver_list.dart';
import '../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../utils/app_theme.dart';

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
                          username: widget.postEntity.userName,
                          date: 'Jul 17',
                          body: widget.postEntity.content,
                          userImage: widget.postEntity.userImage,
                          imagePostUrl: widget.postEntity.image,
                          commentNumber: widget.postEntity.numberOfComments,
                          favNumber: widget.postEntity.numberOfLikes,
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
                      child: ItemComment(
                        name: item.userName!,
                        comment: item.content!,
                        date: '1h',
                        imageUrl:
                            '${UrlConstants.imageBaseUrl}${item.userImage}',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.colorScheme.tertiary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30.0),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    const SizedBox(width: 8.0),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: S.current.write_comment_hint,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const Icon(Icons.send),
                  ],
                ),
              ),
            )
          ],
        );
      },
    );
  }
}

class PostHeader extends StatelessWidget {
  const PostHeader({
    required this.username,
    required this.userImage,
    required this.date,
    required this.body,
    required this.commentNumber,
    required this.favNumber,
    super.key,
    this.imagePostUrl,
  });

  final String username;
  final String userImage;
  final String date;
  final String body;
  final String? imagePostUrl;
  final int commentNumber;
  final int favNumber;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage:
                NetworkImage('${UrlConstants.imageBaseUrl}${userImage}'),
            radius: 24,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // First Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              username,
                              style: AppThemes.textTheme()
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 4),
                            const Image(
                              image:
                                  AssetImage('assets/images/android_bag.png'),
                              width: 24,
                              height: 24,
                            ),
                            Text(' · $date'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Second Row
                Text(
                  body,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),

                // Show image post if available
                if (imagePostUrl != null)
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.0),
                      child: Image.network(
                        '${UrlConstants.imageBaseUrl}${imagePostUrl}',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                // Third Row
                Row(
                  children: [
                    ItemFavoriteAction(
                      label: favNumber,
                      isFavorite: false,
                      postId: '',
                    ),
                    ItemCommentAction(
                      label: commentNumber.toString(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
