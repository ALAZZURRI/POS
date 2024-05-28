import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final Color cardColor;
  final VoidCallback? onTapCallback; // Callback function to be called on tap

  const CategoryItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.cardColor,
    this.onTapCallback, // Optional callback parameter
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapCallback, // Assign the callback function to the onTap event
      child: Container(
        width: 128,
        height: 156,
        margin: const EdgeInsets.all(0),
        child: Card(
          color: cardColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white.withOpacity(0.3),
                ),
                padding: const EdgeInsets.all(12),
                child: const Icon(Icons.code, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 14, color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
