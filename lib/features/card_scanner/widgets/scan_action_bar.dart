import 'package:flutter/material.dart';

class ScanActionBar extends StatelessWidget {
  final VoidCallback onCamera;
  final VoidCallback onGallery;
  final VoidCallback? onReset;
  final bool isLoading;

  const ScanActionBar({super.key, required this.onCamera, required this.onGallery, this.onReset, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: isLoading ? null : onCamera,
            icon: const Icon(Icons.camera_alt_rounded, size: 18),
            label: const Text('Camera'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: isLoading ? null : onGallery,
            icon: const Icon(Icons.photo_library_rounded, size: 18),
            label: const Text('Gallery'),
          ),
        ),
        if (onReset != null) ...[
          const SizedBox(width: 8),
          IconButton.outlined(tooltip: 'Reset', onPressed: isLoading ? null : onReset, icon: const Icon(Icons.refresh_rounded)),
        ],
      ],
    );
  }
}
