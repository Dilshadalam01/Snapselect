import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageGridTile extends StatelessWidget {
  final XFile image;
  final bool isSelected;
  final VoidCallback onTap;

  const ImageGridTile({
    super.key,
    required this.image,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.file(File(image.path), fit: BoxFit.cover),

          if (isSelected)
            Container(
              color: Colors.black,
              alignment: Alignment.topRight,
              padding: const EdgeInsets.all(50),
              child: Icon(Icons.check_circle, color: Colors.green),
            ),
        ],
      ),
    );
  }
}
