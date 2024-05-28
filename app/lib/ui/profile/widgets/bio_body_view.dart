import 'package:flutter/material.dart';

import '../../../app.dart';

class BioBodView extends StatelessWidget {
  const BioBodView({required this.bio, super.key});

  final String bio;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 16,
          ),
          Text(
            bio,
          ),
          const SizedBox(
            height: 16,
          ),
          ChipsItems(
            items: [],
            title: S.current.interests_label,
            isEditMode: false,
          ),
          const SizedBox(
            height: 16,
          ),
          ChipsItems(
            items: [],
            title: S.current.skils_label,
            isEditMode: false,
          )
        ],
      ),
    );
  }
}
