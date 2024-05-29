import 'package:avatar_stack/avatar_stack.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';

class ItemEventHomeView extends BaseWidget {
  ItemEventHomeView({required this.eventEntity, super.key});

  final EventEntity eventEntity;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        navigator.push(AppRouteInfo.eventsDetails(eventEntity));
      },
      child: SizedBox(
        width: Dimens.d256.responsive(),
        height: Dimens.d360.responsive(),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimens.d16.responsive()),
          ),
          elevation: 2,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(Dimens.d16.responsive()),
              topRight: Radius.circular(Dimens.d16.responsive()),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageStack(),
                _buildEventText(),
                // _buildEventAbout(eventEntity.about),
                _buildAvatarStack(),
                _buildSubtitle(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageStack() {
    return Stack(
      children: [
        Positioned(
          child: SizedBox(
            height: Dimens.d148.responsive(),
            width: double.infinity,
            child: Image.network(
              '${UrlConstants.imageBaseUrl}${eventEntity.coverImageName}',
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 8,
          left: 8,
          right: 8,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(Dimens.d8.responsive()),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
                  color: Colors.white.withOpacity(0.7),
                ),
                child: Text(
                  eventEntity.eventDateTime!.toStringWithFormat('EEE, MMM dd'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.red, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: EdgeInsets.all(Dimens.d8.responsive()),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
                  color: Colors.white.withOpacity(0.7),
                ),
                child: const Icon(
                  Icons.bookmark,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEventAbout(String label) {
    return Text(
      label,
      style: AppTextStyles.s14w400Scrim(),
      overflow: TextOverflow.ellipsis, // Enable text ellipsis
      maxLines: 1, // Set maximum number of lines to display
    );
  }

  Widget _buildEventText() {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Text(
        eventEntity.title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }

  Widget _buildAvatarStack() {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: AvatarStack(
        height: Dimens.d48.responsive(),
        avatars: [
          for (var attendee in eventEntity.eventAttendees)
            NetworkImage('${UrlConstants.imageBaseUrl}${attendee.userImage!}'),
        ],
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          const Icon(
            Icons.location_pin,
            color: Colors.red,
          ),
          Expanded(child: Text(eventEntity.address)),
          _buildEnrollButton(context),
        ],
      ),
    );
  }

  Widget _buildEnrollButton(BuildContext context) {
    return FilledButton(
      onPressed: () {
        navigator.showDialog(
          AppPopupInfo.successDialog(
            title: S.current.event_enrolled_title,
            message: S.current.event_enrolled_desc,
            onPositiveButtonPressed: Func0(() {}),
            onNeutralButtonPressed: Func0(() {}),
          ),
          useRootNavigator: false,
        );
      },
      child: Text(
        eventEntity.isEnroledEvent
            ? S.current.join_label
            : S.current.enroll_button_label,
      ),
    );
  }
}
