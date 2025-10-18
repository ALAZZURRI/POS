import 'package:flutter/material.dart';

import '../../../app.dart';

class UserListItem extends StatelessWidget {
  final String name;
  final String mobile;
  final String imageUrl;
  final IconData icon;
  final VoidCallback onAddPressed;

  const UserListItem(
      {required this.name,
      required this.mobile,
      required this.imageUrl,
      required this.onAddPressed,
      required this.icon,
      super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(imageUrl),
      ),
      title: Text(name),
      subtitle: Text(mobile),
      trailing: Container(
        width: 40.0,
        height: 40.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.colorScheme.primary.withOpacity(0.1),
        ),
        child: IconButton(
          icon: Icon(icon),
          color: AppColors.colorScheme.primary,
          onPressed: onAddPressed,
        ),
      ),
    );
  }
}
