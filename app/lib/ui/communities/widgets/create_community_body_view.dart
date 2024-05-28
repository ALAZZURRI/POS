import 'package:flutter/material.dart';

import '../../../app.dart';

class CreateCommunityBodyView extends StatelessWidget {
  const CreateCommunityBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return CreateOrEditCommunityForm(
      isEditMode: false,
    );
  }
}
