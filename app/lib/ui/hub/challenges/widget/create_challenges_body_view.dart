import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/custom_sliver_app_bar.dart';
import '../../../../common_view/custom_sliver_to_box_adapter_rouned.dart';
import 'create_edit_challenges_form.dart';
import 'upload_image_view.dart';

class CreateChallengeBodyView extends StatelessWidget {
  const CreateChallengeBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: CustomScrollView(
        slivers: <Widget>[
          _buildCustomSliverAppBar(),
          _buildCustomSliverToBoxAdapterRouned(),
          _buildChallengeDetailsContent(),
        ],
      ),
    );
  }

  Widget _buildCustomSliverAppBar() {
    return CustomSliverAppBar(
      mode: SliverAppBarMode.color,
      title: S.current.create_challenge_lable,
    );
  }

  Widget _buildCustomSliverToBoxAdapterRouned() {
    return CustomSliverToBoxAdapterRouned(
      backgroundColor: AppColors.challengesColor,
      radius: Radius.circular(Dimens.d16.responsive()),
      child: const UploadImageView(
        imageUrl: null,
      ),
    );
  }

  Widget _buildChallengeDetailsContent() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CreateOrEditChallengeForm(
              isEditMode: false,
            ),
          ],
        ),
      ),
    );
  }
}
