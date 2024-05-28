import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/bloc/home_bloc.dart';
import '../../home/bloc/home_event.dart';

class ItemFavoriteAction extends StatefulWidget {
  final int label;
  final bool isFavorite;
  final String postId;

  const ItemFavoriteAction(
      {required this.label,
      required this.isFavorite,
      required this.postId,
      super.key});

  @override
  _ItemFavoriteState createState() => _ItemFavoriteState();
}

class _ItemFavoriteState extends State<ItemFavoriteAction> {
  bool isFavorite = false;
  int label = 0;

  @override
  void initState() {
    super.initState();
    setState(() {
      isFavorite = widget.isFavorite;
      label = widget.label;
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
              // isFavorite = !isFavorite;
              // if (isFavorite) {
              //   label += 1;
              // } else {
              //   label -= 1;
              // }
              context
                  .read<HomeBloc>()
                  .add(AddLikeButtonHomePressed(postId: widget.postId));
            });
          },
        ),
        Text(label.toString()),
      ],
    );
  }
}
