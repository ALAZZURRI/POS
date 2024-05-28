import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../utils/app_theme.dart';

class UploadImageView extends StatelessWidget {
  final String? imageUrl;

  const UploadImageView({super.key, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Stack(
        children: [
          if (imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                imageUrl!,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            )
          else
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.image,
                    size: 72,
                    color: AppColors.white70,
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    S.current.upload_image_cover_placeholder,
                    style: const TextStyle(
                      fontSize: 18.0,
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    'Max Size (10 MB)',
                    textAlign: TextAlign.center,
                    style: AppThemes.textTheme().bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500, color: Colors.white70),
                  ),
                ],
              ),
            ),
          Positioned(
            bottom: 0,
            right: 8.0,
            child: IconButton(
              icon: const Icon(
                Icons.edit,
                color: AppColors.white,
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
