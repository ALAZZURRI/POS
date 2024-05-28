import 'package:flutter/material.dart';

import '../app.dart';
import 'shimmer/rounded_rectangle_shimmer.dart';

class LoadingItem extends StatelessWidget {
  const LoadingItem({super.key});

  @override
  Widget build(BuildContext context) {
    return RounedRectangleShimmer(
      width: double.infinity,
      height: Dimens.d60.responsive(),
    );
  }
}
