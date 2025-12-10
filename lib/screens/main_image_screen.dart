import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snapselect/widgets/app_header.dart';

import '../widgets/image_scroll.dart';

class MainImageScreen extends StatelessWidget {
  static const routeName = '/main_image_screen';

  final List<XFile> images;
  final bool showHeader;

  const MainImageScreen({
    super.key,
    required this.images,
    this.showHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    final img = images;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (showHeader)
              AppHeader(
                title: 'Preview',
                onClose: () => Navigator.pop(context),
              ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: ImageScroll(images: img),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
