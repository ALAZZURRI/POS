import 'package:flutter/material.dart';

import '../../../app.dart';

class CircleWithTextWidget extends StatelessWidget {
  const CircleWithTextWidget(
      {required this.label,
      required this.color,
      required this.imageUrl,
      super.key});

  final String label;
  final Color color;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Padding(
            padding: EdgeInsets.all(Dimens.d16.responsive()),
            child: CustomNetworkImage(
              source: Source.Network,
              height: Dimens.d64.responsive(),
              width: Dimens.d64.responsive(),
              url: imageUrl,
              shape: ImageShape.Circle,
            )),
        Positioned(
          bottom: Dimens.d8.responsive(),
          child: Container(
            width: Dimens.d24.responsive(),
            height: Dimens.d24.responsive(),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Center(
                child: Text(
              label,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
            )),
          ),
        ),
      ],
    );
  }
}
