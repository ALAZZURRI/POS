import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../app.dart';
import 'loading_item.dart';
import 'shimmer/shimmer_loading.dart';

class ListViewLoader extends StatelessWidget {
  const ListViewLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: UiConstants.shimmerItemCount,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Dimens.d8.responsive(),
          vertical: Dimens.d4.responsive(),
        ),
        child: const ShimmerLoading(
          loadingWidget: LoadingItem(),
          isLoading: true,
          child: LoadingItem(),
        ),
      ),
    );
  }
}
