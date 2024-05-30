import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../common_view/custom_spacer.dart';

class ItemEventView extends BaseWidget {
  ItemEventView(
      {required this.eventEntity, required this.onEnrollCallback, super.key});

  final EventEntity eventEntity;
  final void Function(EventEntity) onEnrollCallback;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        navigator.push(AppRouteInfo.eventsDetails(eventEntity));
      },
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEventImage(),
            CustomSpace(
                type: SpaceType.horizontal, spaceValue: Dimens.d8.responsive()),
            _buildEventDetails(context),
          ],
        ),
      ),
    );
  }

  Widget _buildEventImage() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
      ),
      elevation: 5,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(Dimens.d8.responsive())),
        child: CustomNetworkImage(
          source: Source.Network,
          height: Dimens.d132.responsive(),
          width: Dimens.d100.responsive(),
          url: '${UrlConstants.imageBaseUrl}${eventEntity.coverImageName}',
          shape: ImageShape.Box,
        ),
      ),
    );
  }

  Widget _buildEventDetails(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSpace(
              type: SpaceType.vertical, spaceValue: Dimens.d8.responsive()),
          _buildEventDateTime(eventEntity.eventDateTime!
              .toStringWithFormat('EEE, MMM dd • hh:mm a')),
          CustomSpace(
              type: SpaceType.vertical, spaceValue: Dimens.d4.responsive()),
          _buildEventTitle(eventEntity.title),
          _buildEventAbout(eventEntity.about),
          CustomSpace(
              type: SpaceType.vertical, spaceValue: Dimens.d16.responsive()),
          _buildLocationAndEnrollButton(context, eventEntity.address),
        ],
      ),
    );
  }

  Widget _buildEventDateTime(String label) {
    return Text(
      label,
      textAlign: TextAlign.center,
      style: AppTextStyles.s14w700Primary(),
    );
  }

  Widget _buildEventTitle(String label) {
    return Text(
      label,
      style: AppTextStyles.s16w700Scrim(),
    );
  }

  Widget _buildEventAbout(String label) {
    return Text(
      label,
      style: AppTextStyles.s14w400Scrim(),
      overflow: TextOverflow.ellipsis, // Enable text ellipsis
      maxLines: 2, // Set maximum number of lines to display
    );
  }

  Widget _buildLocationAndEnrollButton(
      BuildContext context, String locationLabel) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Icon(
          Icons.location_pin,
          color: AppColors.current.primaryColor,
        ),
        Expanded(
            child: Text(
          locationLabel,
          style: AppTextStyles.s14w400Scrim(),
        )),
        _buildEnrollButton(context),
      ],
    );
  }

  Widget _buildEnrollButton(BuildContext context) {
    final bool isEnrolled = eventEntity.isEnroledEvent; // Store for readability
    return FilledButton(
      onPressed: () {
        onEnrollCallback(eventEntity);
      },
      child: Text(
        isEnrolled ? S.current.join_label : S.current.enroll_button_label,
        style: AppTextStyles.s14w400Secondary(),
      ),
    );
  }
}
