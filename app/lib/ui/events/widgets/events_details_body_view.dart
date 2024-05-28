import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/custom_button_rouned.dart';
import '../../../common_view/custom_section_child_view.dart';
import '../../../common_view/custom_sliver_app_bar.dart';
import '../../../common_view/custom_spacer.dart';
import '../../../common_view/paged_view/common_paged_sliver_grid.dart';
import '../../../common_view/paged_view/controller/common_paging_controller.dart';

class EventsDetailsBodyView extends StatelessWidget {
  const EventsDetailsBodyView(
      {required this.eventEntity,
      required this.bloc,
      required this.pagingController,
      super.key});
  final EventEntity eventEntity;

  final EventsDetailsBloc bloc;
  final CommonPagingController<EventAttendeesEntity> pagingController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.white,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            _buildEventDetailsAppBar(eventEntity.title),
            _buildEventDetailsContent(),
            _buildMembersList(),
            _buildEnrollButton(
                S.current.enroll_button_label, AppColors.current.primaryColor),
          ],
        ),
      ),
    );
  }

  Widget _buildEventDetailsAppBar(String title) {
    return CustomSliverAppBar(
      mode: SliverAppBarMode.image,
      title: title,
      coverImageUrl:
          '${UrlConstants.imageBaseUrl}${eventEntity.coverImageName}',
    );
  }

  Widget _buildEventDetailsContent() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ItemEventDetailsInfoView(
              title: eventEntity.eventDateTime!
                  .toStringWithFormat('dd MMMM, yyyy'),
              subtitle:
                  eventEntity.eventDateTime!.toStringWithFormat('EEEE, h:mma'),
              icon: Icons.date_range,
            ),
            const SizedBox(
              height: 8,
            ),
            ItemEventDetailsInfoView(
              title: 'Gala Convention Center',
              subtitle: eventEntity.address,
              icon: Icons.location_pin,
            ),
            _buildVerticalSpacer(Dimens.d16.responsive()),
            _buildAbout(
              eventEntity.about,
            ),
            _buildVerticalSpacer(Dimens.d8.responsive()),
            _buildSectionTitle(S.current.going_label)
          ],
        ),
      ),
    );
  }

  Widget _buildMembersList() {
    return CommonPagedSliverGrid<EventAttendeesEntity>(
      pagingController: pagingController,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 0,
        mainAxisSpacing: 0,
        childAspectRatio: 0.80,
      ),
      itemBuilder: (context, item, index) => MemberGridItem(
        imageUrl: 'https://i.pravatar.cc/150?img=$index',
        title: item.userName!,
      ),
    );
  }

  Widget _buildEnrollButton(String title, Color backgroundColor) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: CustomButtonRouned(
          title: title,
          backgroundColor: backgroundColor,
          onPressed: () {},
        ),
      ),
    );
  }

  Widget _buildVerticalSpacer(double height) {
    return CustomSpace(
        type: SpaceType.vertical, spaceValue: height.responsive());
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.s16w700Scrim(),
    );
  }

  Widget _buildAbout(String text) {
    return CustomSectionChildView(
      title: S.current.about,
      child: Text(
        text,
        style: AppTextStyles.s14w400Scrim(),
      ),
    );
  }
}
