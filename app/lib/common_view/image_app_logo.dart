import 'package:flutter/material.dart';

import '../../../app.dart';
import '../utils/app_asset.dart';

class ImageAppLogo extends StatelessWidget {
  const ImageAppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppAsset.appLogo, // Replace with the path to your image asset
        width: double.infinity,
        height: Dimens.d248.responsive(),
      ),
    );
  }
}
