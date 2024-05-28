import 'package:flutter/material.dart';

import '../../../../app.dart';

class QuizzesBodyView extends StatelessWidget {
  const QuizzesBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 10,
      itemBuilder: (BuildContext context, int index) {
        return const ItemNotification();
      },
      separatorBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Divider(
            height: 1,
            color: Colors.grey.shade300,
          ),
        );
      },
    );
  }
}
