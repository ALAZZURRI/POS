import 'package:flutter/material.dart';

import '../../../app.dart';

class CreateOrEditPostBodyView extends StatelessWidget {
  const CreateOrEditPostBodyView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundImage:
                    NetworkImage('https://i.pravatar.cc/150?img=4'),
                radius: 32,
                // Add your user's profile image here
              ),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8.0),
                    TextField(
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: S.current.write_comment_hint,
                        border: InputBorder.none,
                      ),
                      maxLines: 4,
                      style: const TextStyle(),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
        ],
      ),
    ));
  }
}
