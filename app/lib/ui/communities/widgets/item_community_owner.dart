import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';

class CommunityOwnerView extends BaseWidget {
  final String ownerName;
  final String imageUrl;

  CommunityOwnerView({
    required this.ownerName,
    required this.imageUrl,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        navigator.push(const AppRouteInfo.profile(''));
      },
      child: Row(
        children: [
          CustomNetworkImage(
              source: Source.Network,
              url: imageUrl,
              width: Dimens.d56.responsive(),
              height: Dimens.d56.responsive(),
              shape: ImageShape.Circle),
          SizedBox(width: Dimens.d8.responsive()),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(S.current.owner_label,
                    style: AppTextStyles.s14w400Scrim()),
                Text(ownerName,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.s16w700Scrim()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
