import 'package:flutter/material.dart';

import '../../../app.dart';

class MyRequestsCommunitiesBodyView extends StatelessWidget {
  const MyRequestsCommunitiesBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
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
          icon: Icons.menu_open_sharp,
          onAddPressed: () {
            _showModalBottomSheet(context);
          },
        );
      },
    );
  }
}

void _showModalBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20.0),
        topRight: Radius.circular(20.0),
      ),
    ),
    builder: (BuildContext context) {
      return Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            _buildBottomSheetItem(context,
                icon: Icons.done, label: S.current.approval_label, onTap: () {
              Navigator.pop(context);
            }),
            const SizedBox(height: 16),
            _buildBottomSheetItem(context,
                icon: Icons.close, label: S.current.rejcect_label, onTap: () {
              Navigator.pop(context);
            }),
          ],
        ),
      );
    },
  );
}

Widget _buildBottomSheetItem(BuildContext context,
    {required IconData icon,
    required String label,
    required VoidCallback onTap}) {
  return InkWell(
    onTap: onTap,
    child: Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: ShapeDecoration(
            color: Colors.grey.withOpacity(0.10),
            shape: const CircleBorder(
              side: BorderSide(width: 1, color: Colors.transparent),
            ),
          ),
          child: Icon(
            icon,
            size: 24,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 8),
        Text(label),
      ],
    ),
  );
}
