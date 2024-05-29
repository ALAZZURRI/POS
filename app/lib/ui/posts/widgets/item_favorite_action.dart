import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/bloc/home_bloc.dart';
import '../../home/bloc/home_event.dart';
import 'likes_body_view.dart';

class ItemFavoriteAction extends StatefulWidget {
  final int numberOfLikes;
  final bool isFavorite;
  final String postId;

  const ItemFavoriteAction(
      {required this.numberOfLikes,
      required this.isFavorite,
      required this.postId,
      super.key});

  @override
  _ItemFavoriteState createState() => _ItemFavoriteState();
}

class _ItemFavoriteState extends State<ItemFavoriteAction> {
  bool isFavorite = false;
  int numberOfLikes = 0;

  @override
  void initState() {
    super.initState();
    setState(() {
      isFavorite = widget.isFavorite;
      numberOfLikes = widget.numberOfLikes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.favorite,
            color: isFavorite ? Colors.red : Colors.black,
          ),
          onPressed: () {
            setState(() {
              isFavorite = !isFavorite;
              if (isFavorite) {
                numberOfLikes += 1;
              } else {
                numberOfLikes -= 1;
              }
              context
                  .read<HomeBloc>()
                  .add(AddLikeButtonHomePressed(postId: widget.postId));
            });
          },
        ),
        InkWell(
            onTap: () {
              showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  showDragHandle: true,
                  builder: (context) {
                    return FractionallySizedBox(
                      heightFactor: 0.9,
                      child: LikesBodyView(postId: widget.postId),
                    );
                  });
            },
            child: Text(numberOfLikes.toString())),
      ],
    );
  }
}
