import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../../common_view/base_widget.dart';
import '../../main_challenges/widgets/challenge_item.dart';
import 'challenge_state.dart';

class ChallengesListBodyView extends BaseWidget {
  ChallengesListBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ChallengeStateView(onChipSelected: (selectedLabel) {
            print('Selected label: $selectedLabel');
          }),
        ),
        Expanded(child: _buildChlalengesList()),
      ],
    );
  }

  Widget _buildChlalengesList() => ListView.builder(
        itemCount: 30,
        itemBuilder: (BuildContext context, int index) {
          return ChallengeItem(
            title: 'Responsive Mobile Layout',
            subtitle: 'Code · 7 days left',
            isJoined: true,
            iconColor: Colors.blue,
            onTapCallback: () {
              navigator.push(const AppRouteInfo.challengeDetails());
            },
          );
        },
      );
}
