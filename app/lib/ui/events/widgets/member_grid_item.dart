import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../common_view/custom_spacer.dart';

class MemberGridItem extends BaseWidget {
  final String imageUrl;
  final String title;

  MemberGridItem({
    required this.imageUrl,
    required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        navigator.push(const AppRouteInfo.profile(''));
      },
      child: _buildMemberInfo(),
    );
  }

  Widget _buildMemberInfo() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildMemberImage(),
        _buildVerticalSpacer(Dimens.d4.responsive()),
        _buildMemberTitle(),
      ],
    );
  }

  Widget _buildMemberImage() {
    return CustomNetworkImage(
      source: Source.Network,
      url: imageUrl,
      width: Dimens.d72.responsive(),
      height: Dimens.d72.responsive(),
      shape: ImageShape.Circle,
    );
  }

  Widget _buildVerticalSpacer(double spaceValue) {
    return CustomSpace(
      type: SpaceType.vertical,
      spaceValue: spaceValue.responsive(),
    );
  }

  Widget _buildMemberTitle() {
    return Text(
      title,
      style: AppTextStyles.s14w400Scrim()
          .copyWith(overflow: TextOverflow.ellipsis),
    );
  }
}
