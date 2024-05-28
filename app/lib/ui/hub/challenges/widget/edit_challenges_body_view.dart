import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/custom_sliver_app_bar.dart';
import 'create_edit_challenges_form.dart';

class EditChallengeBodyView extends StatelessWidget {
  const EditChallengeBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: CustomScrollView(
        slivers: <Widget>[
          _buildEditChallengeAppBar(),
          _buildChallengeDetailsContent(),
        ],
      ),
    );
  }

  Widget buildBottomContainer() {
    return Container(
      height: Dimens.d24.responsive(),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Dimens.d40.responsive()),
        ),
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

  Widget _buildEditChallengeAppBar() {
    return CustomSliverAppBar(
      mode: SliverAppBarMode.image,
      title: S.current.edit_challenge_lable,
      coverImageUrl:
          'https://images.unsplash.com/photo-1526047932273-341f2a7631f9?q=80&w=2080&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    );
  }
}
