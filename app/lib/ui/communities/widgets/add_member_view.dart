import 'package:flutter/material.dart';

import '../../../app.dart';

class AddMemberView extends StatelessWidget {
  const AddMemberView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Text(S.current.add_member_label),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.colorScheme.tertiary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: const Row(
              children: [
                Icon(Icons.search),
                SizedBox(width: 8.0),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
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
              return UserListItem(
                name: 'User $index',
                mobile: 'Android Developer',
                // Replace with the actual image URL or AssetImage
                imageUrl: 'https://i.pravatar.cc/150?img=4',
                icon: Icons.add,
                onAddPressed: () {
                  // Handle add button action for this user
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
