import 'package:flutter/material.dart';

import '../app.dart';

class CustomSliverGrid extends StatelessWidget {
  const CustomSliverGrid({
    required this.onTap,
    required this.builder,
    required this.size,
    super.key,
  });

  final Widget Function(int index) builder;
  final int size;

  final void Function(
    int index,
  ) onTap;

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 0,
        mainAxisSpacing: 0,
        childAspectRatio: 0.80,
      ),
      delegate: SliverChildBuilderDelegate(
        (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              onTap(index);
            },
            child: Padding(
              padding: EdgeInsets.all(Dimens.d8.responsive()),
              child: builder(
                  index), // Use the builder function to create dynamic child widgets
            ),
          );
        },
        childCount: size,
      ),
    );
  }
}
