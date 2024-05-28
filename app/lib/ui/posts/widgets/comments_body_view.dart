import 'package:flutter/material.dart';
import '../../../app.dart';

class CommentsBodyView extends StatelessWidget {
  const CommentsBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Text(S.current.comments_label),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: 30, // Replace with the actual number of users
            separatorBuilder: (BuildContext context, int index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Divider(
                color: Colors.grey.shade300,
              ),
            ),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ItemComment(
                  name: 'User $index',
                  comment:
                      "The real death is that no one in the world remembers you. The real death is that no one in the world remembers you.",
                  date: '1h',
                  imageUrl: 'https://i.pravatar.cc/150?img=4',
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.colorScheme.tertiary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                const SizedBox(width: 8.0),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: S.current.write_comment_hint,
                      border: InputBorder.none,
                    ),
                  ),
                ),
                const Icon(Icons.send),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
