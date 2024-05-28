import 'package:flutter/material.dart';

import '../../../app.dart';

class EditCommunityBodyView extends StatelessWidget {
  const EditCommunityBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return CreateOrEditCommunityForm(
      isEditMode: true,
    );
  }
}
