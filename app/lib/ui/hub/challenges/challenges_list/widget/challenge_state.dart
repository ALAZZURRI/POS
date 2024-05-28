import 'package:flutter/material.dart';

import '../../../../../app.dart';

class ChallengeStateView extends StatefulWidget {
  final Function(String)? onChipSelected;

  const ChallengeStateView({super.key, this.onChipSelected});

  @override
  _ChallengeStateViewState createState() => _ChallengeStateViewState();
}

class _ChallengeStateViewState extends State<ChallengeStateView> {
  int selectedIdx = -1;

  // List of strings
  List<String> chipLabels = ['Compldate', 'Joined', 'Active'];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0, // Space between chips
      runSpacing: 8.0, // Space between lines
      children: List<Widget>.generate(chipLabels.length, (index) {
        final label = chipLabels[index];
        return ChoiceChip(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
            side: const BorderSide(color: Colors.blue),
          ),
          label: Text(
            label,
            style: TextStyle(
              color: selectedIdx == index ? Colors.white : Colors.blue,
            ),
          ),
          selected: selectedIdx == index,
          showCheckmark: selectedIdx != index,
          onSelected: (isSelected) {
            setState(() {
              selectedIdx = isSelected ? index : -1;
              if (widget.onChipSelected != null && isSelected) {
                widget.onChipSelected!(label);
              }
            });
          },
          backgroundColor:
              selectedIdx == index ? Colors.blue : Colors.transparent,
          selectedColor: AppColors.challengesColor,
        );
      }),
    );
  }
}
