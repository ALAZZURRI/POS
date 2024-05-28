import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomNetworkImage extends StatelessWidget {
  final String url;
  final double width;
  final double height;
  final ImageType type;

  const CustomNetworkImage({
    required this.url,
    required this.width,
    required this.height,
    required this.type,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case ImageType.Circle:
        return _buildCircleProfileImage();
      case ImageType.Box:
        return _buildBoxProfileImage();
      default:
        return Container();
    }
  }

  Widget _buildCircleProfileImage() {
    return Container(
      padding: const EdgeInsets.all(24),
      width: width,
      height: height,
      decoration: ShapeDecoration(
        image: DecorationImage(
          image: CachedNetworkImageProvider(url),
          fit: BoxFit.cover,
        ),
        shape: const CircleBorder(
          side: BorderSide(width: 2, color: Color(0xFFF6F8FE)),
        ),
      ),
    );
  }

  Widget _buildBoxProfileImage() {
    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      placeholder: (context, url) => _buildPlaceholder(),
      errorWidget: (context, url, error) => _buildErrorWidget(),
    );
  }

  Widget _buildPlaceholder() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildErrorWidget() {
    return const Center(
      child: Icon(
        Icons.error,
        color: Colors.red,
      ),
    );
  }
}

enum ImageType {
  Circle,
  Box,
  // Add more types as needed
}
