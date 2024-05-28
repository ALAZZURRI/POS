import 'package:flutter/material.dart';

import '../../../../app.dart';

class CommentsScreen extends StatelessWidget {
  const CommentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: CommentsBodyView(),
    );
  }
}

