import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageScroll extends StatefulWidget {
  final List<XFile> images;

  const ImageScroll({super.key, required this.images});

  @override
  State<ImageScroll> createState() => _ImageScrollState();
}

class _ImageScrollState extends State<ImageScroll> {
  final _controller = PageController();

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return Container(
        height: 220,
        color: Colors.black,
        alignment: Alignment.center,
        child: Text('No Image Selected'),
      );
    }
    return SizedBox(
      height: 220,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.images.length,
        itemBuilder: (_, index) {
          return Image.file(File(widget.images[index].path), fit: BoxFit.cover);
        },
      ),
    );
  }
}
