import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dartx/dartx.dart';
import 'package:flutter/material.dart';

enum Source {
  // Use a more descriptive name like ImageSource
  Network,
  Local,
}

enum ImageShape {
  // Use a more descriptive name like ImageShape
  Circle,
  Box,
}

class CustomNetworkImage extends StatelessWidget {
  final String? url; // For Network images
  final String? filePath; // For Local images
  final double width;
  final double height;
  final Source source;
  final ImageShape shape;

  const CustomNetworkImage({
    required this.source,
    required this.width,
    required this.height,
    this.url,
    this.filePath,
    this.shape = ImageShape.Box, // Set a default shape
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Widget image;
    switch (source) {
      case Source.Network:
        image = CachedNetworkImage(
          imageUrl: url!, // Ensure url is not null after check
          width: width,
          height: height,
          fit: BoxFit.cover,
          placeholder: (context, url) => _buildPlaceholder(),
          errorWidget: (context, url, error) => _buildErrorWidget(),
        );
        break;
      case Source.Local:
        image = !filePath.isNotNullOrBlank // Check for null and empty filePath
            ? _buildErrorWidget()
            : Image.file(
                File(filePath!), // Ensure filePath is not null after check
                width: width,
                height: height,
                fit: BoxFit.cover,
              );
        break;
    }

    if (shape == ImageShape.Circle) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(width / 2),
        child: image,
      );
    } else {
      return image;
    }
  }

  Widget _buildPlaceholder() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      color: Colors.red.withOpacity(0.2),
      height: height,
      width: width,
      child: const Center(
        child: Icon(
          Icons.error,
          color: Colors.red,
        ),
      ),
    );
  }
}
