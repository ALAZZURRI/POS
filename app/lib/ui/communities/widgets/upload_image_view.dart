import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app.dart';
import '../../../utils/app_theme.dart';

// Enum to specify image source
enum ImageSourceType { network, file }

class UploadImageView extends StatelessWidget {
  final String? imageUrl;
  final ImageSourceType? imageSourceType;

  const UploadImageView({
    super.key,
    this.imageUrl,
    this.imageSourceType,
  });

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
          if (imageUrl != null && imageSourceType != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: imageSourceType == ImageSourceType.network
                  ? Image.network(
                      imageUrl!,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : Image.file(
                      File(imageUrl!),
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
              onPressed: () async {
                // Handle image selection
                final ImagePicker picker = ImagePicker();
                final XFile? pickedFile = await picker.pickImage(
                  source: ImageSource.gallery,
                );

                if (pickedFile != null) {
                  // Perform necessary action with pickedFile
                }
              },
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
