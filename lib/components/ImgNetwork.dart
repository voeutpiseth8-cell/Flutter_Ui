import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class imgNetwork extends StatelessWidget {
  const imgNetwork({
    super.key,
    required this.imageUrl,
    this.width = 45,
    this.height = 45,
  });
  final double width;
  final double height;
  final String imageUrl;
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      placeholder: (context, url) => CircularProgressIndicator(),
      errorWidget: (context, url, error) => Icon(Icons.error),
    );
  }
}
