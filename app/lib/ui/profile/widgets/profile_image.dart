import 'package:flutter/material.dart';

import '../../../app.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    required this.isMe,
    required this.imageUrl,
    super.key,
  });

  final bool isMe;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomNetworkImage(
            source: Source.Network,
            url: imageUrl,
            width: Dimens.d100.responsive(),
            height: Dimens.d100.responsive(),
            shape: ImageShape.Circle),
        Visibility(
          visible: isMe,
          child: Container(
            width: 32.0,
            height: 32.0,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.orangeLite,
            ),
            child: const Center(
              child: Icon(
                Icons.edit,
                color: AppColors.white,
                size: 16.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
