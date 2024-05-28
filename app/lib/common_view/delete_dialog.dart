import 'package:app/app.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DeleteDialog extends StatelessWidget {
  const DeleteDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Lottie.asset(
          'assets/animation/animation_delete.json', // Replace with the actual path to your Lottie file
          height: 156.0, // Adjust the height as needed
          width: 156.0, // Adjust the width as needed
        ),
        const SizedBox(
            height: 10.0), // Add some space between Lottie animation and title
        Text(
          S.current.delete_community_title,
          style: const TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(
            height: 10.0), // Add some space between title and description
        Center(
          child: Text(
            S.current.delete_community_desc,
            style: const TextStyle(
              fontSize: 16.0,
            ),
          ),
        ),
        const SizedBox(
            height: 20.0), // Add some space between description and button
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(width: 1.0, color: Colors.red),
                ),
                child: const Text('Cancel'),
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.red, // Set button color to green
                    foregroundColor: Colors.white),
                child: const Text('Delete'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
