import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared/shared.dart';

import '../app.dart';
import 'base_widget.dart';

// ignore: must_be_immutable
class SuccessDialog extends BaseWidget {
  final String title;
  final String content;
  Func0<void>? onAddPressed;

  SuccessDialog({
    required this.title,
    required this.content,
    required this.onAddPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Lottie.asset(
          Assets.animation.animationSuccess,
          height: 156.0,
          width: 156.0,
        ),
        const SizedBox(height: 10.0),
        Text(
          title,
          style: const TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10.0),
        Center(
          child: Text(
            content,
            style: const TextStyle(
              fontSize: 16.0,
            ),
          ),
        ),
        const SizedBox(height: 20.0),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  navigator.pop();
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.green,
                  side: const BorderSide(width: 1.0, color: Colors.green),
                ),
                child: Text(S.current.got_it_label),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton(
                onPressed:
                    onAddPressed?.call, // Use the provided callback function
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.green,
                ),
                child: const Text('Add'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
