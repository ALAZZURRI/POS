import 'package:app/app.dart';
import 'package:app/utils/app_theme.dart';
import 'package:flutter/material.dart';

class UploadImageView extends StatelessWidget {
  final String? imageUrl;

  const UploadImageView({super.key, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.colorScheme.primary.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: AppColors.colorScheme.primary,
          style: BorderStyle.solid,
          width: 2.0,
        ),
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
                    color: AppColors.colorScheme.primary,
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    S.current.upload_image_cover_placeholder,
                    style: const TextStyle(
                      fontSize: 18.0,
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
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          Positioned(
            top: 8.0,
            right: 8.0,
            child: IconButton(
              icon: Icon(
                Icons.edit,
                color: AppColors.colorScheme.primary,
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}


//  showModalBottomSheet(
//                     context: context,
//                     isScrollControlled: true,
//                     showDragHandle: true,
//                     builder: (context) {
//                       return const FractionallySizedBox(
//                         heightFactor: 0.9,
//                         child: MyApp(),
//                       );
//                     });
