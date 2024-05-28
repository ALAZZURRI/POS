import 'package:app/app.dart';
import 'package:flutter/material.dart';

class CustomSliverToBoxAdapterRouned extends StatelessWidget {
  const CustomSliverToBoxAdapterRouned({
    required this.child,
    required this.backgroundColor,
    required this.radius,
    super.key,
  });

  final Widget child;
  final Color backgroundColor;
  final Radius radius;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        height: Dimens.d200.responsive(),
        color: backgroundColor,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              bottom: Dimens.d42.responsive(),
              child: child,
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: buildBottomContainer(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBottomContainer() {
    return Container(
      height: Dimens.d24.responsive(),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: radius,
        ),
      ),
    );
  }
}
