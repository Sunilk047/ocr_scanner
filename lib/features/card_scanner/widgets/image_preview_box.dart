import 'dart:io';
import 'package:flutter/material.dart';

class ImagePreviewBox extends StatelessWidget {
  final File? image;
  final IconData placeholderIcon;
  final String placeholderText;

  const ImagePreviewBox({
    super.key,
    this.image,
    this.placeholderIcon = Icons.image_outlined,
    this.placeholderText = 'Scanned image will appear here',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: image != null
          ? Image.file(image!, fit: BoxFit.cover, width: double.infinity, errorBuilder: (_, __, ___) => _placeholder())
          : _placeholder(),
    );
  }

  Widget _placeholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(placeholderIcon, size: 52, color: Colors.grey.shade400),
          const SizedBox(height: 10),
          Text(placeholderText, style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
        ],
      ),
    );
  }
}
